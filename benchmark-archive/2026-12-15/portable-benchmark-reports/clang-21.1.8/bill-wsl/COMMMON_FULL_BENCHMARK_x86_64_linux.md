# nvarray common-path full benchmark (x86_64, linux)

Measured on December 15, 2026 on Bill-WSL with Clang 21.1.8. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:47 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1906/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.78× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 880.0 | 3,030.0 | 3.44× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 880.0 | 2,810.0 | 3.19× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 870.0 | 2,620.0 | 3.01× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 880.0 | 2,600.0 | 2.95× slower |
| ceil **NumPy wins** | 1,024 elements | 632.4 | 1,812.4 | 2.87× slower |
| trunc **NumPy wins** | 1,024 elements | 747.0 | 2,044.0 | 2.74× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,440.0 | 3,900.1 | 2.71× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,450.0 | 3,910.1 | 2.70× slower |
| rint **NumPy wins** | 1,024 elements | 725.0 | 1,765.0 | 2.43× slower |
| floor **NumPy wins** | 1,024 elements | 662.4 | 1,494.3 | 2.26× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,470.0 | 3,020.1 | 2.05× slower |
| fmin.different **NumPy wins** | 1,024 elements | 778.0 | 1,568.5 | 2.02× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 720.0 | 1,440.0 | 2.00× slower |
| minimum **NumPy wins** | 1,024 elements | 763.6 | 1,452.8 | 1.90× slower |
| fmin **NumPy wins** | 1,024 elements | 869.0 | 1,601.5 | 1.84× slower |
| fmax **NumPy wins** | 1,024 elements | 834.5 | 1,532.0 | 1.84× slower |
| maximum **NumPy wins** | 1,024 elements | 764.6 | 1,403.4 | 1.84× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,720.0 | 2,990.1 | 1.74× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,405.0 | 2,400.0 | 1.71× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,620.0 | 2,715.0 | 1.68× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,560.2 | 19,960.2 | 1.59× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,819.1 | 4,405.7 | 1.56× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,160.2 | 17,380.2 | 1.56× slower |
| isnan **NumPy wins** | 1,024 elements | 600.5 | 899.5 | 1.50× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,400.2 | 19,675.2 | 1.47× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,915.1 | 2,790.0 | 1.46× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,900.0 | 1.45× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,680.0 | 2,380.0 | 1.42× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,444.7 | 4,814.8 | 1.40× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 750.0 | 1,020.0 | 1.36× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,087.0 | 1,420.6 | 1.31× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 790.0 | 1,030.0 | 1.30× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 728.1 | 936.6 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,300.0 | 21,600.0 | 1.25× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 762.6 | 942.1 | 1.24× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,600.0 | 19,200.0 | 1.23× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,450.0 | 1,775.0 | 1.22× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 727.9 | 890.7 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,801.0 | 19,101.0 | 1.21× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 737.2 | 885.0 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 869.9 | 1,038.9 | 1.19× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,680.1 | 9,140.2 | 1.19× slower |
| log **NumPy wins** | 1,024 elements | 5,483.6 | 6,523.1 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,300.0 | 21,600.0 | 1.18× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,300.0 | 19,200.0 | 1.18× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,670.0 | 1,960.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,900.0 | 21,000.5 | 1.17× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,366.6 | 7,409.1 | 1.16× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,370.1 | 8,555.2 | 1.16× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 739.2 | 857.5 | 1.16× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 883.3 | 1,024.6 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,200.5 | 21,100.0 | 1.16× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,455.3 | 24,820.4 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,100.0 | 18,600.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,300.0 | 18,800.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,200.0 | 18,600.0 | 1.15× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 739.3 | 847.0 | 1.15× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,090.1 | 10,400.2 | 1.14× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,870.3 | 23,815.3 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,600.0 | 18,900.0 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 757.2 | 852.7 | 1.13× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 756.9 | 850.3 | 1.12× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,235.1 | 11,480.2 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,600.0 | 18,500.0 | 1.11× slower |
| vecdot **NumPy wins** | 1,024 elements | 852.0 | 941.5 | 1.11× slower |
| log1p **NumPy wins** | 1,024 elements | 7,181.1 | 7,917.1 | 1.10× slower |
| sqrt out **NumPy wins** | 512 elements | 945.1 | 1,040.1 | 1.10× slower |
| argmin **NumPy wins** | 1,024 elements | 1,783.5 | 1,929.5 | 1.08× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 2,050.0 | 1.08× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 8,290.1 | 8,910.1 | 1.07× slower |
| log2 **NumPy wins** | 1,024 elements | 6,036.1 | 6,347.6 | 1.05× slower |
| argmax **NumPy wins** | 1,024 elements | 1,775.5 | 1,864.0 | 1.05× slower |
| isinf **NumPy wins** | 1,024 elements | 672.0 | 701.5 | 1.04× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,660.1 | 9,030.1 | 1.04× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,909.6 | 7,197.1 | 1.04× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,684.6 | 5,911.6 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 114.5 | 118.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 115.0 | 119.0 | 1.03× slower |
| Array method: max **NumPy wins** | 1,024 elements | 901.1 | 930.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 112.5 | 116.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 112.5 | 116.0 | 1.03× slower |
| Array method: min **NumPy wins** | 1,024 elements | 910.5 | 934.6 | 1.03× slower |
| logical and **NumPy wins** | 1,024 elements | 1,654.3 | 1,687.4 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 990.4 | 1,003.7 | 1.01× slower |
| divide **NumPy wins** | 1,024 elements | 988.3 | 1,000.9 | 1.01× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,645.7 | 1,655.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 14,926.2 | 15,003.7 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 14,850.7 | 14,914.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 79.6 | 79.8 | 1.00× slower |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| arctan | 1,024 elements | 6,739.1 | 6,695.1 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 80.4 | 79.8 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 669.6 | 663.2 | 1.01× faster |
| isfinite | 1,024 elements | 714.5 | 705.5 | 1.01× faster |
| Output reuse: exp | 512 × 3, float64 | 7,525.1 | 7,420.1 | 1.01× faster |
| int64 | scalar 3 | 374.5 | 368.0 | 1.02× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 510.0 | 1.02× faster |
| sign | 1,024 elements | 1,191.3 | 1,159.9 | 1.03× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,280.0 | 2,210.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 139,087.3 | 134,099.3 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 4,700.0 | 1.04× faster |
| Array method: tolist | 3 elements | 210.6 | 200.8 | 1.05× faster |
| integer not equal | 1,024 elements, int64 | 718.0 | 680.8 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.5 | 4,550.0 | 1.06× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| exp | 1,024 elements | 5,722.1 | 5,413.1 | 1.06× faster |
| Output reuse: less | 512 × 3, float64 | 920.0 | 870.0 | 1.06× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 660.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 25,453.3 | 23,980.3 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,700.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,664.0 | 109,532.9 | 1.07× faster |
| Output reuse: equal | 512 × 3, float64 | 900.1 | 845.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 4,500.0 | 1.07× faster |
| integer operator.equal | 1,024 elements, int64 | 737.1 | 691.0 | 1.07× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 850.0 | 1.07× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.1 | 840.0 | 1.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 410.0 | 1.07× faster |
| Output reuse: log2 | 8 × 3, float64 | 520.0 | 480.0 | 1.08× faster |
| pow | 3 elements | 446.5 | 407.9 | 1.09× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 510.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 790.0 | 1.10× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,390.2 | 8,520.1 | 1.10× faster |
| random.uniform | 1,024 elements | 8,333.1 | 7,558.6 | 1.10× faster |
| left shift | 1,024 elements | 816.9 | 740.5 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 4,800.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| operator.left shift | 1,024 elements | 809.7 | 728.7 | 1.11× faster |
| power | 3 elements | 444.7 | 399.2 | 1.11× faster |
| around | 1,024 elements | 1,882.0 | 1,684.0 | 1.12× faster |
| interp | 1,024 elements | 6,362.1 | 5,691.1 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 4,900.0 | 1.12× faster |
| divmod | 1,024 elements | 9,528.2 | 8,465.4 | 1.13× faster |
| Array method: tobytes | 3 elements | 159.3 | 141.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,987.0 | 98,907.3 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 19,220.2 | 16,975.2 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 580.0 | 510.0 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 720.2 | 633.2 | 1.14× faster |
| bincount | 1,024 elements | 1,387.0 | 1,218.0 | 1.14× faster |
| greater equal | 1,024 elements | 643.6 | 564.1 | 1.14× faster |
| not equal | 1,024 elements | 625.9 | 548.2 | 1.14× faster |
| greater | 1,024 elements | 638.6 | 559.0 | 1.14× faster |
| logical not | 1,024 elements | 1,117.8 | 978.2 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 294.7 | 257.6 | 1.14× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 480.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 4,700.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 399.0 | 347.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 4,600.0 | 1.15× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 460.0 | 1.15× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 390.0 | 1.15× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,350.0 | 1,170.0 | 1.15× faster |
| Array method: transpose | 3 elements | 340.5 | 294.5 | 1.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,400.1 | 4,655.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,605.7 | 77,216.0 | 1.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,750.5 | 1.16× faster |
| equal | 1,024 elements | 632.7 | 543.2 | 1.16× faster |
| round.decimals | 1,024 elements | 4,775.1 | 4,093.1 | 1.17× faster |
| Output reuse: cos | 512 × 3, float64 | 8,570.2 | 7,345.1 | 1.17× faster |
| less equal | 1,024 elements | 650.7 | 557.6 | 1.17× faster |
| around.decimals | 1,024 elements | 4,926.6 | 4,193.6 | 1.17× faster |
| remainder | 1,024 elements | 7,810.0 | 6,641.5 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 441.7 | 374.5 | 1.18× faster |
| Output reuse: clip | 512 × 3, float64 | 3,210.1 | 2,700.1 | 1.19× faster |
| less | 1,024 elements | 648.3 | 543.8 | 1.19× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 360.0 | 1.19× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| round | 1,024 elements | 1,868.3 | 1,561.9 | 1.20× faster |
| Array method: reshape | 1,024 elements | 276.9 | 231.2 | 1.20× faster |
| floor divide | 1,024 elements | 8,784.8 | 7,331.7 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: arcsin | 8 × 3, float64 | 590.0 | 490.0 | 1.20× faster |
| mod | 3 elements | 424.6 | 352.3 | 1.21× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 770.0 | 1.21× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 770.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 360.0 | 297.5 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 249.5 | 205.0 | 1.22× faster |
| mod | 1,024 elements | 8,090.7 | 6,620.1 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| remainder | 3 elements | 438.8 | 355.5 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| square | 3 elements | 412.5 | 333.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,350.0 | 2,700.0 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,900.0 | 1.24× faster |
| squeeze | 1 × 3 | 367.0 | 293.0 | 1.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,425.1 | 3,530.1 | 1.25× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 1,170.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 7,700.0 | 1.27× faster |
| sin out | 512 elements | 3,885.0 | 3,050.0 | 1.27× faster |
| Output reuse: sin | 512 × 3, float64 | 9,205.1 | 7,215.1 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 7,600.0 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 430.0 | 1.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,922.8 | 15,542.7 | 1.28× faster |
| floor divide | 3 elements | 429.0 | 333.7 | 1.29× faster |
| trunc | 3 elements | 433.5 | 335.5 | 1.29× faster |
| Arguments: array copy | 8 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| Arguments: array copy | 512 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| multiply | 1,024 elements | 749.4 | 576.1 | 1.30× faster |
| Output reuse: floor divide | 8 × 3, float64 | 840.0 | 645.1 | 1.30× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,080.0 | 3,100.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 189.6 | 143.0 | 1.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 410.2 | 308.9 | 1.33× faster |
| integer maximum | 1,024 elements, int64 | 1,130.9 | 851.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Array method: ravel | 3 elements | 188.9 | 141.2 | 1.34× faster |
| flip | 1,024 elements | 558.0 | 416.5 | 1.34× faster |
| Array method: reshape | 3 elements | 275.4 | 204.3 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 4,200.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| zeros | 1,024 elements | 306.4 | 224.4 | 1.37× faster |
| log10 | 1,024 elements | 9,204.6 | 6,737.1 | 1.37× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,950.1 | 5,085.0 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,000.1 | 8,770.1 | 1.37× faster |
| signbit | 1,024 elements | 616.0 | 450.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,750.5 | 4,200.0 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,065.1 | 8,795.1 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 4,300.0 | 1.37× faster |
| Arguments: asarray copy | 8 × 3, float64 | 220.0 | 160.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.0 | 320.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,900.0 | 1.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,760.2 | 8,525.2 | 1.38× faster |
| Output reuse: power | 8 × 3, float64 | 980.0 | 710.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.5 | 4,200.0 | 1.38× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,384.3 | 14,751.7 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,600.0 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,935.1 | 8,600.1 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 10,500.0 | 1.39× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,420.1 | 3,880.1 | 1.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 820.0 | 585.0 | 1.40× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,010.0 | 720.0 | 1.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 660.0 | 470.0 | 1.40× faster |
| Arguments: astype copy | 512 × 3, float64 | 240.0 | 170.0 | 1.41× faster |
| nvarray | 3 elements | 200.2 | 141.8 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| empty | 3 elements | 246.5 | 173.8 | 1.42× faster |
| add | 1,024 elements | 727.7 | 512.2 | 1.42× faster |
| integer abs | 1,024 elements, int64 | 707.1 | 496.9 | 1.42× faster |
| copysign | 3 elements | 428.5 | 301.0 | 1.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 990.0 | 695.0 | 1.42× faster |
| fromiter | 1,024 elements | 21,852.8 | 15,320.7 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,070.0 | 750.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,200.5 | 12,000.0 | 1.43× faster |
| zeros | 3 elements | 202.0 | 140.4 | 1.44× faster |
| empty | 1,024 elements | 250.7 | 174.2 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: add | 512 × 3, float64 | 1,030.0 | 710.0 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 10,601.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,200.0 | 12,500.0 | 1.46× faster |
| concatenate | 1,024 elements | 1,116.5 | 765.5 | 1.46× faster |
| flip | 3 elements | 560.5 | 384.0 | 1.46× faster |
| subtract | 1,024 elements | 800.4 | 547.6 | 1.46× faster |
| float64 | scalar 1,024 | 201.0 | 137.5 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 2,800.0 | 1.46× faster |
| concatenate | 3 elements | 681.5 | 465.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,800.0 | 1,900.0 | 1.47× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 575.1 | 390.0 | 1.47× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 460.0 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,525.0 | 1,030.0 | 1.48× faster |
| integer absolute | 1,024 elements, int64 | 783.5 | 528.9 | 1.48× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| integer minimum | 1,024 elements, int64 | 852.1 | 574.1 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,550.0 | 6,400.0 | 1.49× faster |
| Array method: prod | 1,024 elements | 2,041.0 | 1,363.0 | 1.50× faster |
| float64 | scalar 3 | 203.0 | 135.5 | 1.50× faster |
| where(condition): 1d | 8 elements | 420.0 | 280.1 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,740.0 | 1,160.1 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 9,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 3,000.0 | 1.50× faster |
| Arguments: astype copy | 8 × 3, float64 | 240.0 | 160.0 | 1.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 685.3 | 452.8 | 1.51× faster |
| unique | 1,024 elements | 12,252.2 | 8,091.9 | 1.51× faster |
| random.seed | seed value | 1,676.5 | 1,105.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,450.0 | 14,800.5 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| square | 1,024 elements | 731.5 | 482.0 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,600.0 | 5,000.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 6,500.0 | 1.52× faster |
| Output reuse: tan | 512 × 3, float64 | 11,540.2 | 7,555.1 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,000.0 | 1.53× faster |
| fmax | 3 elements | 457.0 | 298.0 | 1.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,305.0 | 850.0 | 1.54× faster |
| iterable | 1,024 elements | 188.0 | 122.0 | 1.54× faster |
| Arguments: bincount weights | 512 elements | 1,250.0 | 810.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,800.0 | 12,800.0 | 1.55× faster |
| iterable | 3 elements | 193.0 | 124.5 | 1.55× faster |
| atleast 1d | 1,024 elements | 353.5 | 227.5 | 1.55× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| arctan2 | 1,024 elements | 15,030.2 | 9,660.6 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,300.0 | 1.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,520.1 | 2,900.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| hypot | 1,024 elements | 10,175.1 | 6,517.1 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 759.5 | 486.2 | 1.56× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,001.0 | 12,801.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,850.5 | 9,500.0 | 1.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,190.0 | 760.0 | 1.57× faster |
| fmin | 3 elements | 464.5 | 296.5 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 770.0 | 490.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 841.0 | 534.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,001.0 | 14,600.0 | 1.58× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,610.1 | 2,290.1 | 1.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 950.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,300.0 | 1.58× faster |
| Array method: astype | 1,024 elements | 908.2 | 573.2 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.0 | 2,300.0 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,160.0 | 730.0 | 1.59× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 610.0 | 1.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 1,100.0 | 1.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,400.0 | 14,700.0 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,650.5 | 4,800.0 | 1.59× faster |
| Array method: copy | 3 elements | 286.3 | 179.6 | 1.59× faster |
| atleast 1d | 3 elements | 353.5 | 221.5 | 1.60× faster |
| Output reuse: rint | 8 × 3, float64 | 415.0 | 260.0 | 1.60× faster |
| empty like | 3 elements | 341.0 | 213.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| expm1 | 3 elements | 428.5 | 267.5 | 1.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 66,725.9 | 41,605.6 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,800.0 | 14,800.0 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 945.9 | 588.0 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,175.0 | 730.0 | 1.61× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| bincount | 3 elements | 438.0 | 272.0 | 1.61× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,160.0 | 720.0 | 1.61× faster |
| Output reuse: sin | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,501.0 | 13,900.0 | 1.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,700.0 | 14,600.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,250.5 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| degrees | 3 elements | 355.8 | 218.4 | 1.63× faster |
| array | 3 elements | 367.2 | 225.1 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,110.0 | 680.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,100.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| atleast 2d | 1,024 elements | 646.0 | 394.5 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,800.0 | 1.64× faster |
| sqrt out | 8 elements | 460.0 | 280.0 | 1.64× faster |
| rad2deg | 3 elements | 359.2 | 218.6 | 1.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,901.0 | 13,900.0 | 1.65× faster |
| Array method: flatten | 3 elements | 300.1 | 181.8 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,600.0 | 1.65× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| take | 1,024 elements | 2,532.0 | 1,525.5 | 1.66× faster |
| deg2rad | 3 elements | 357.9 | 215.5 | 1.66× faster |
| radians | 3 elements | 358.4 | 215.4 | 1.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,666.1 | 46,050.6 | 1.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,665.0 | 2,200.1 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.5 | 900.0 | 1.67× faster |
| sin out | 8 elements | 520.0 | 310.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,200.0 | 2,500.0 | 1.68× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Output reuse: right shift | 8 × 3, int64 | 740.0 | 440.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,680.0 | 1,590.0 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 870.0 | 515.0 | 1.69× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| nvarray | 1,024 elements | 332.9 | 196.6 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,901.0 | 14,100.0 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 891.0 | 524.5 | 1.70× faster |
| where(condition): 1d | 512 elements | 1,430.0 | 840.0 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,710.0 | 1,000.0 | 1.71× faster |
| atleast 2d | 3 elements | 676.5 | 395.5 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 770.0 | 450.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 3D vector subtraction | pre-existing rows | 420.7 | 245.1 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,550.0 | 1.72× faster |
| fabs | 3 elements | 459.0 | 267.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 900.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,366.7 | 3,115.4 | 1.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,100.0 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 570.1 | 330.0 | 1.73× faster |
| multiply | 3 elements | 408.6 | 236.5 | 1.73× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| log1p | 3 elements | 418.5 | 241.5 | 1.73× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| var | 1,024 elements | 12,970.7 | 7,480.1 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 380.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,101.0 | 13,300.0 | 1.74× faster |
| subtract | 3 elements | 407.6 | 234.4 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 5,800.0 | 1.74× faster |
| add | 3 elements | 392.6 | 225.4 | 1.74× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 470.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| logical or | 1,024 elements | 1,649.5 | 941.7 | 1.75× faster |
| Output reuse: stack | 512 × 3, float64 | 7,580.1 | 4,320.0 | 1.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,880.0 | 1,070.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 880.1 | 500.0 | 1.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 850.0 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 430.0 | 1.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 430.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 63,985.9 | 36,145.4 | 1.77× faster |
| logical xor | 3 elements | 415.0 | 234.2 | 1.77× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,560.0 | 880.0 | 1.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 1,630.1 | 1.77× faster |
| Arguments: take clip | 512 × 3, float64 | 3,175.0 | 1,790.1 | 1.77× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,280.0 | 720.1 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 450.0 | 1.78× faster |
| arctan | 3 elements | 414.0 | 232.5 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,750.5 | 2,100.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,400.0 | 1.79× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.5 | 2,400.0 | 1.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,220.0 | 680.0 | 1.79× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 245.0 | 1.80× faster |
| Output reuse: concatenate | 8 × 3, float64 | 880.0 | 490.0 | 1.80× faster |
| ptp | 1,024 elements | 3,192.5 | 1,775.5 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 66,285.8 | 36,795.5 | 1.80× faster |
| logical or | 3 elements | 418.1 | 231.7 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,201.0 | 12,300.5 | 1.80× faster |
| frombuffer.writable | 3 elements | 317.0 | 175.5 | 1.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 435.0 | 240.0 | 1.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,085.0 | 1,700.0 | 1.81× faster |
| log2 | 3 elements | 417.0 | 229.5 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| var | 3 elements | 11,264.6 | 6,182.1 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,250.0 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| divide | 3 elements | 392.7 | 214.9 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| true divide | 3 elements | 395.1 | 215.5 | 1.83× faster |
| sinh | 3 elements | 418.5 | 228.0 | 1.84× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 370.0 | 1.84× faster |
| rint | 3 elements | 410.0 | 223.0 | 1.84× faster |
| fromiter | 3 elements | 797.5 | 433.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,400.0 | 5,100.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,800.0 | 12,301.0 | 1.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 419.7 | 226.4 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| bitwise and | 1,024 elements | 757.3 | 407.7 | 1.86× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 749.0 | 403.1 | 1.86× faster |
| isscalar | 1,024 elements | 826.0 | 444.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,150.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 5,100.0 | 1.86× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,765.0 | 2,020.1 | 1.86× faster |
| 3D vector addition | pre-existing rows | 422.4 | 226.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 2,250.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 230.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,201.0 | 11,850.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 400.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,084.3 | 1,111.4 | 1.88× faster |
| normalize | 1,024 elements | 3,130.0 | 1,668.6 | 1.88× faster |
| where(condition): 2d | 512 × 2 | 5,070.1 | 2,700.1 | 1.88× faster |
| arange | 1,024 elements | 777.2 | 413.8 | 1.88× faster |
| 3D vector component-wise division | pre-existing rows | 409.3 | 217.7 | 1.88× faster |
| integer power | 1,024 elements, int64 | 2,074.7 | 1,103.1 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 666.0 | 353.8 | 1.88× faster |
| log | 3 elements | 470.0 | 249.5 | 1.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.5 | 2,600.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,750.0 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 2,147.8 | 1,138.1 | 1.89× faster |
| Arguments: transpose axes | 8 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.5 | 10,800.0 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,651.6 | 873.8 | 1.89× faster |
| bitwise or | 1,024 elements | 775.5 | 409.7 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 421.6 | 222.4 | 1.90× faster |
| 2D vector addition | pre-existing rows | 420.3 | 221.6 | 1.90× faster |
| arcsinh | 3 elements | 425.5 | 224.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.5 | 10,050.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,010.0 | 1,580.0 | 1.91× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 7,400.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 2,700.0 | 1.91× faster |
| log10 | 3 elements | 445.5 | 233.5 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 423.0 | 221.6 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 3,350.5 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 410.8 | 214.9 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,300.0 | 1.91× faster |
| arcsin | 3 elements | 465.0 | 243.0 | 1.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 790.1 | 412.6 | 1.91× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 360.1 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,050.5 | 12,500.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 4,901.5 | 2,546.6 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.1 | 290.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,501.0 | 9,550.5 | 1.94× faster |
| maximum | 3 elements | 421.0 | 217.3 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,085.0 | 560.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 2,516.1 | 1,296.3 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.5 | 2,600.0 | 1.94× faster |
| Arguments: fromiter count | 512 Python integers | 14,125.2 | 7,265.1 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,500.0 | 12,600.0 | 1.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 7,600.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,850.0 | 10,700.0 | 1.95× faster |
| integer add | 1,024 elements, int64 | 745.0 | 381.5 | 1.95× faster |
| integer true divide | 1,024 elements, int64 | 2,539.7 | 1,300.3 | 1.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| clip | 1,024 elements | 3,183.6 | 1,629.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.5 | 10,600.0 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,410.4 | 1,228.3 | 1.96× faster |
| Arguments: empty like shape | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| Array method: astype | 3 elements | 390.0 | 198.5 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,850.0 | 10,100.0 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,250.0 | 10,300.0 | 1.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,950.5 | 7,600.0 | 1.97× faster |
| operator.divmod | 3 elements | 1,020.1 | 518.3 | 1.97× faster |
| sin | 3 elements | 367.4 | 186.4 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,331.5 | 675.5 | 1.97× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,425.2 | 6,800.1 | 1.97× faster |
| ndim | 3 elements | 285.0 | 144.0 | 1.98× faster |
| ndim | 1,024 elements | 291.0 | 147.0 | 1.98× faster |
| integer power | 3 elements, int64 | 403.5 | 203.8 | 1.98× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 35,320.5 | 17,815.3 | 1.98× faster |
| matmul | 1,024 elements | 909.7 | 458.8 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,000.0 | 12,100.0 | 1.98× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,600.0 | 7,350.5 | 1.99× faster |
| integer pow | 3 elements, int64 | 404.8 | 203.8 | 1.99× faster |
| sinh | 1,024 elements | 11,853.2 | 5,939.6 | 2.00× faster |
| frombuffer | 1,024 elements | 354.5 | 177.5 | 2.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,385.2 | 8,700.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,100.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,800.0 | 12,400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,050.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| isscalar | 3 elements | 849.0 | 424.5 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,600.5 | 11,800.0 | 2.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,760.4 | 15,350.2 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,250.5 | 12,100.0 | 2.00× faster |
| integer divmod | 3 elements, int64 | 987.5 | 492.5 | 2.01× faster |
| frombuffer | 3 elements | 359.0 | 179.0 | 2.01× faster |
| Array method: flatten | 1,024 elements | 500.4 | 249.4 | 2.01× faster |
| integer operator.negative | 1,024 elements, int64 | 619.7 | 308.8 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,550.5 | 12,200.0 | 2.01× faster |
| bitwise invert | 1,024 elements | 594.9 | 295.6 | 2.01× faster |
| arctan2 | 3 elements | 429.1 | 212.8 | 2.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,845.3 | 15,290.2 | 2.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,280.0 | 1,130.0 | 2.02× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,160.1 | 1,565.1 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,000.0 | 9,900.0 | 2.02× faster |
| exp | 3 elements | 474.0 | 234.5 | 2.02× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,450.0 | 2,200.0 | 2.02× faster |
| Array method: copy | 1,024 elements | 511.6 | 252.9 | 2.02× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,450.0 | 1,210.0 | 2.02× faster |
| copy | 3 elements | 567.5 | 280.0 | 2.03× faster |
| isnan | 3 elements | 394.5 | 194.5 | 2.03× faster |
| diagonal | 1 × 3 | 906.0 | 446.0 | 2.03× faster |
| isinf | 3 elements | 416.5 | 205.0 | 2.03× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,325.2 | 6,550.1 | 2.03× faster |
| arccos | 3 elements | 370.6 | 182.1 | 2.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,800.0 | 2.04× faster |
| size | 3 elements | 332.0 | 163.0 | 2.04× faster |
| fmin.different | 3 elements | 413.5 | 203.0 | 2.04× faster |
| tan | 3 elements | 373.1 | 182.9 | 2.04× faster |
| invert | 1,024 elements | 596.4 | 292.3 | 2.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,590.4 | 15,475.2 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| cos | 3 elements | 373.3 | 181.9 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.5 | 2,800.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,850.5 | 11,600.0 | 2.06× faster |
| size | 1,024 elements | 345.0 | 167.5 | 2.06× faster |
| isfinite | 3 elements | 430.5 | 209.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,301.0 | 5,000.0 | 2.06× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| Output reuse: vecdot | 8 × 3, float64 | 950.0 | 460.0 | 2.07× faster |
| minimum | 3 elements | 448.8 | 217.3 | 2.07× faster |
| arange | 3 elements | 459.4 | 222.4 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.5 | 750.0 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,550.0 | 2,200.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,050.1 | 2,440.0 | 2.07× faster |
| logical and | 3 elements | 419.3 | 202.5 | 2.07× faster |
| signbit | 3 elements | 421.5 | 203.5 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,730.0 | 1,315.1 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 368.0 | 177.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 5,000.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.5 | 2,400.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| repeat | 1,024 elements | 2,882.5 | 1,371.5 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,700.0 | 2.11× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,133.3 | 3,858.1 | 2.11× faster |
| hypot | 3 elements | 422.5 | 200.3 | 2.11× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 900.0 | 2.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 616.5 | 292.0 | 2.11× faster |
| bitwise not | 1,024 elements | 616.8 | 292.1 | 2.11× faster |
| integer mod | 3 elements, int64 | 424.1 | 200.5 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 894.6 | 422.6 | 2.12× faster |
| Output reuse: take | 8 × 3, float64 | 1,970.0 | 930.0 | 2.12× faster |
| empty like | 1,024 elements | 382.0 | 180.0 | 2.12× faster |
| interp.periodic | 1,024 elements | 38,940.0 | 18,331.7 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.1 | 320.0 | 2.13× faster |
| Output reuse: hypot | 8 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,600.0 | 9,600.0 | 2.15× faster |
| right shift | 3 elements | 410.5 | 191.3 | 2.15× faster |
| bitwise or | 3 elements | 389.3 | 181.3 | 2.15× faster |
| integer less equal | 3 elements, int64 | 415.1 | 193.1 | 2.15× faster |
| integer positive | 3 elements, int64 | 365.3 | 169.9 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,650.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,600.0 | 2.15× faster |
| integer equal | 3 elements, int64 | 406.2 | 188.5 | 2.15× faster |
| integer greater equal | 3 elements, int64 | 408.7 | 189.4 | 2.16× faster |
| floor | 3 elements | 387.8 | 179.7 | 2.16× faster |
| negative | 1,024 elements | 629.2 | 291.5 | 2.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 8,200.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| bitwise and | 3 elements | 391.0 | 180.4 | 2.17× faster |
| integer multiply | 3 elements, int64 | 402.7 | 185.6 | 2.17× faster |
| bitwise invert | 3 elements | 354.8 | 163.5 | 2.17× faster |
| integer negative | 3 elements, int64 | 392.1 | 180.6 | 2.17× faster |
| ceil | 3 elements | 392.2 | 180.6 | 2.17× faster |
| integer less | 3 elements, int64 | 408.0 | 187.8 | 2.17× faster |
| integer minimum | 3 elements, int64 | 409.7 | 188.5 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,300.0 | 2.17× faster |
| integer greater | 3 elements, int64 | 410.3 | 188.4 | 2.18× faster |
| sign | 3 elements | 364.2 | 167.2 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 423.8 | 194.5 | 2.18× faster |
| invert | 3 elements | 354.2 | 162.3 | 2.18× faster |
| bitwise not | 3 elements | 356.5 | 163.0 | 2.19× faster |
| diagonal | 32 × 32 | 952.5 | 435.5 | 2.19× faster |
| integer add | 3 elements, int64 | 402.4 | 183.9 | 2.19× faster |
| left shift | 3 elements | 409.0 | 186.8 | 2.19× faster |
| nonzero | 1,024 elements | 3,258.0 | 1,487.0 | 2.19× faster |
| integer remainder | 3 elements, int64 | 425.9 | 194.3 | 2.19× faster |
| operator.xor | 1,024 elements | 788.3 | 358.7 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,000.5 | 9,100.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,500.0 | 2.20× faster |
| in-place power | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer subtract | 3 elements, int64 | 411.2 | 186.9 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,750.5 | 11,700.0 | 2.20× faster |
| Arguments: take clip | 8 × 3, float64 | 1,510.0 | 685.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 377.9 | 171.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,750.5 | 12,100.0 | 2.21× faster |
| operator.matmul | 1,024 elements | 867.0 | 392.0 | 2.21× faster |
| greater | 3 elements | 416.2 | 188.0 | 2.21× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| logical not | 3 elements | 361.2 | 163.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,850.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,101.0 | 2,300.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,300.0 | 10,500.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,800.0 | 12,500.0 | 2.22× faster |
| squared length | 1,024 elements | 776.5 | 349.1 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 12,000.0 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 639.6 | 286.4 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,000.0 | 9,400.0 | 2.23× faster |
| positive | 3 elements | 359.3 | 160.8 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 18,100.0 | 8,100.0 | 2.23× faster |
| unravel index | 3 elements | 913.0 | 408.5 | 2.24× faster |
| less | 3 elements | 417.5 | 186.6 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 466.6 | 208.4 | 2.24× faster |
| 2D vector unary plus | pre-existing rows | 401.5 | 179.3 | 2.24× faster |
| not equal | 3 elements | 423.4 | 189.0 | 2.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 7,401.0 | 2.24× faster |
| squared distance | 1,024 elements | 1,775.5 | 790.6 | 2.25× faster |
| frombuffer.writable | 1,024 elements | 395.5 | 176.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,400.5 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,000.0 | 3,101.0 | 2.26× faster |
| equal | 3 elements | 425.5 | 188.4 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 8,800.0 | 2.26× faster |
| integer maximum | 3 elements, int64 | 411.0 | 181.7 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,250.5 | 2.27× faster |
| abs | 1,024 elements | 639.4 | 282.0 | 2.27× faster |
| column stack | 1,024 elements | 3,222.0 | 1,421.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,600.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| bitwise xor | 1,024 elements | 855.2 | 376.2 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.5 | 1,450.5 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,250.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.5 | 1,400.0 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 7,399.0 | 3,230.0 | 2.29× faster |
| 3D vector unary plus | pre-existing rows | 396.5 | 173.0 | 2.29× faster |
| bitwise xor | 3 elements | 436.3 | 190.0 | 2.30× faster |
| array split | 1,024 elements | 9,284.1 | 4,032.0 | 2.30× faster |
| absolute | 1,024 elements | 652.5 | 283.2 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,000.0 | 2,600.0 | 2.31× faster |
| integer not equal | 3 elements, int64 | 434.8 | 188.2 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,250.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| sqrt | 3 elements | 349.7 | 150.9 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.5 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,590.0 | 680.0 | 2.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,550.5 | 7,500.0 | 2.34× faster |
| less equal | 3 elements | 438.5 | 187.2 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 10,200.0 | 2.34× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 680.0 | 290.0 | 2.34× faster |
| greater equal | 3 elements | 445.1 | 189.5 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,400.0 | 4,000.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,400.0 | 7,400.0 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| inner | 1,024 elements | 958.0 | 407.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,800.5 | 10,101.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| copysign | 1,024 elements | 1,363.5 | 576.5 | 2.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,450.5 | 10,300.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| copy | 1,024 elements | 851.5 | 358.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 2,200.0 | 2.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 447.0 | 187.0 | 2.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| 3D vector absolute value | pre-existing rows | 370.2 | 154.6 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 371.0 | 154.3 | 2.40× faster |
| divmod | 3 elements | 997.1 | 414.5 | 2.41× faster |
| Array method: all | 1,024 elements | 1,713.0 | 711.9 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,701.0 | 3,200.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| nonzero | 3 elements | 701.5 | 291.0 | 2.41× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,250.5 | 3,000.0 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 437.0 | 180.5 | 2.42× faster |
| array equiv | 1,024 elements | 2,494.0 | 1,030.0 | 2.42× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,800.0 | 9,000.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,650.5 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,650.0 | 2.42× faster |
| abs | 3 elements | 369.5 | 152.4 | 2.42× faster |
| cumprod | 1,024 elements | 5,371.5 | 2,213.1 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| eye | 2 × 2 | 1,297.5 | 534.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 3,950.0 | 2.43× faster |
| amin | 1,024 elements | 2,058.6 | 846.7 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| absolute | 3 elements | 372.4 | 152.9 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 461.8 | 189.2 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.5 | 1,700.0 | 2.44× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,100.0 | 9,050.5 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| amax | 1,024 elements | 2,055.1 | 840.2 | 2.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.1 | 1,160.0 | 2.45× faster |
| random.randint | 1,024 elements | 14,065.7 | 5,736.1 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,300.0 | 2.46× faster |
| sin | 1,024 elements | 6,390.9 | 2,596.0 | 2.46× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,300.0 | 7,400.5 | 2.47× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,300.1 | 2,140.1 | 2.48× faster |
| result type | 1,024 elements | 267.8 | 108.1 | 2.48× faster |
| result type | 3 elements | 267.6 | 108.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,450.0 | 2.48× faster |
| in-place mod | 1,024 elements | 9,200.0 | 3,700.0 | 2.49× faster |
| where | 1,024 elements | 1,748.0 | 701.3 | 2.49× faster |
| integer operator.less equal | 3 elements, int64 | 449.3 | 180.1 | 2.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,250.5 | 2,500.0 | 2.50× faster |
| array equal | 1,024 elements | 2,158.0 | 862.0 | 2.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 6,700.0 | 2.51× faster |
| flatnonzero | 1,024 elements | 3,880.5 | 1,544.0 | 2.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,715.0 | 1,080.0 | 2.51× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,090.1 | 2,420.1 | 2.52× faster |
| operator.left shift | 3 elements | 462.3 | 183.6 | 2.52× faster |
| operator.floordiv | 3 elements | 473.8 | 188.1 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| shape | 1,024 elements | 293.0 | 116.0 | 2.53× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 950.0 | 2.53× faster |
| shape | 3 elements | 293.5 | 116.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 452.0 | 178.2 | 2.54× faster |
| bool | scalar 1,024 | 293.0 | 115.5 | 2.54× faster |
| integer operator.equal | 3 elements, int64 | 480.9 | 189.5 | 2.54× faster |
| integer operator.greater equal | 3 elements, int64 | 456.6 | 179.9 | 2.54× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 660.0 | 260.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,050.0 | 1,200.0 | 2.54× faster |
| integer operator.not equal | 3 elements, int64 | 447.7 | 176.1 | 2.54× faster |
| bool | scalar 3 | 293.5 | 115.0 | 2.55× faster |
| diag | 32 elements | 1,432.5 | 561.0 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.1 | 270.0 | 2.56× faster |
| integer remainder | 1,024 elements, int64 | 7,830.0 | 3,057.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,050.0 | 800.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| dot | 1,024 elements | 985.5 | 384.5 | 2.56× faster |
| array split | 3 elements | 8,245.1 | 3,214.5 | 2.56× faster |
| integer mod | 1,024 elements, int64 | 7,866.2 | 3,065.4 | 2.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,700.5 | 2.57× faster |
| negative | 3 elements | 393.3 | 153.2 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| split | 1,024 elements | 10,618.1 | 4,126.6 | 2.57× faster |
| Array method: max | 3 elements | 667.0 | 259.2 | 2.57× faster |
| integer absolute | 3 elements, int64 | 458.2 | 177.9 | 2.58× faster |
| count nonzero | 3 elements | 431.5 | 167.5 | 2.58× faster |
| Array method: prod | 3 elements | 818.0 | 317.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,550.0 | 600.0 | 2.58× faster |
| Array method: min | 3 elements | 665.9 | 257.5 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| random.rand | 3 elements | 734.0 | 283.5 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,230.0 | 860.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,050.5 | 3,100.0 | 2.60× faster |
| operator.right shift | 3 elements | 483.3 | 186.0 | 2.60× faster |
| Output reuse: take | 512 × 3, float64 | 3,950.1 | 1,520.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 520.0 | 200.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 650.0 | 250.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,800.5 | 3,000.0 | 2.60× faster |
| nanmax | 1,024 elements, finite/NaN | 3,689.5 | 1,418.0 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 9,613.3 | 3,691.5 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 502.7 | 192.1 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 414.8 | 158.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| operator.divmod | 1,024 elements | 9,718.7 | 3,706.3 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| operator.xor | 3 elements | 473.4 | 179.9 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| integer operator.multiply | 3 elements, int64 | 509.8 | 193.7 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,550.5 | 4,000.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 4,800.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| column stack | 3 elements | 1,989.5 | 751.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 650.0 | 245.0 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 414.1 | 156.0 | 2.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,571.7 | 3,226.2 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,200.0 | 7,600.0 | 2.66× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,040.1 | 765.1 | 2.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,120.0 | 795.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.5 | 10,000.0 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 420.3 | 157.4 | 2.67× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,350.0 | 880.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,700.0 | 4,000.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,600.0 | 7,700.5 | 2.68× faster |
| Output reuse: round | 8 × 3, float64 | 1,365.1 | 510.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,500.0 | 9,500.0 | 2.68× faster |
| prod | 1,024 elements | 3,022.5 | 1,126.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,700.0 | 9,200.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,701.0 | 9,200.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,600.0 | 3,200.0 | 2.69× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,720.0 | 640.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: greater | 8 × 3, float64 | 660.0 | 245.0 | 2.69× faster |
| isneginf | 1,024 elements | 2,172.5 | 805.0 | 2.70× faster |
| Array method: sum | 1,024 elements | 959.5 | 354.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.absolute | 3 elements, int64 | 418.7 | 154.1 | 2.72× faster |
| interp.unordered | 3 elements | 857.5 | 315.5 | 2.72× faster |
| integer true divide | 3 elements, int64 | 921.1 | 338.5 | 2.72× faster |
| vstack | 1,024 elements | 3,048.0 | 1,120.0 | 2.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.5 | 1,450.5 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,350.5 | 7,100.0 | 2.73× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,890.0 | 1,060.1 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| integer divide | 3 elements, int64 | 923.0 | 335.8 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector negation | pre-existing rows | 425.3 | 154.6 | 2.75× faster |
| integer operator.bitwise and | 3 elements, int64 | 476.3 | 173.1 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,801.0 | 9,700.0 | 2.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 840.1 | 304.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,700.5 | 2.76× faster |
| reshape | 1,024 elements | 872.5 | 315.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,650.5 | 2,400.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,800.5 | 9,300.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| split | 3 elements | 9,249.6 | 3,326.0 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,950.5 | 700.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 1,950.0 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| transpose | 1 × 3 | 527.0 | 188.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,100.0 | 10,000.0 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,600.0 | 2.81× faster |
| integer positive | 1,024 elements, int64 | 682.5 | 241.7 | 2.82× faster |
| sort | 3 elements, non-monotonic | 1,039.5 | 368.0 | 2.82× faster |
| Output reuse: less equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,850.0 | 7,000.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,950.5 | 2,450.0 | 2.84× faster |
| around.decimals | 3 elements | 3,284.0 | 1,156.5 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,000.5 | 9,500.0 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| nanmin | 1,024 elements, finite/NaN | 3,916.0 | 1,368.0 | 2.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,410.0 | 1,540.0 | 2.86× faster |
| 2D vector negation | pre-existing rows | 430.2 | 150.2 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,500.0 | 2.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,825.1 | 1,330.0 | 2.88× faster |
| transpose | 16 × 64 | 525.0 | 182.5 | 2.88× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,960.0 | 680.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| eye | 32 × 32 | 1,799.0 | 619.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,800.0 | 960.1 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 485.5 | 164.5 | 2.95× faster |
| integer operator.true divide | 3 elements, int64 | 1,031.8 | 348.6 | 2.96× faster |
| integer floor divide | 1,024 elements, int64 | 7,927.1 | 2,674.1 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,450.0 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,550.0 | 2.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,650.5 | 1,900.0 | 2.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,950.0 | 2.97× faster |
| diag | 3 elements | 1,405.0 | 471.5 | 2.98× faster |
| operator.floordiv | 1,024 elements | 7,806.2 | 2,604.2 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 750.1 | 250.0 | 3.00× faster |
| interp | 3 elements | 928.5 | 309.0 | 3.00× faster |
| arcsinh | 1,024 elements | 18,630.7 | 6,197.1 | 3.01× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,410.0 | 800.0 | 3.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,150.5 | 1,700.0 | 3.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,795.0 | 1,575.0 | 3.04× faster |
| vstack | 3 elements | 2,360.5 | 774.5 | 3.05× faster |
| arccos | 1,024 elements | 6,481.4 | 2,124.6 | 3.05× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,680.4 | 9,400.2 | 3.05× faster |
| Output reuse: stack | 8 × 3, float64 | 2,930.1 | 960.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 19,785.2 | 6,475.1 | 3.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,150.0 | 4,300.5 | 3.06× faster |
| integer operator.positive | 1,024 elements, int64 | 675.2 | 220.8 | 3.06× faster |
| array equiv | 3 elements | 1,950.0 | 636.5 | 3.06× faster |
| cos | 1,024 elements | 6,623.5 | 2,160.6 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.5 | 1,500.5 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,400.0 | 3.07× faster |
| round.decimals | 3 elements | 3,340.0 | 1,085.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| Array method: any | 3 elements | 1,492.5 | 483.5 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.5 | 1,650.5 | 3.09× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,250.0 | 1,050.1 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,550.5 | 500.0 | 3.10× faster |
| Output reuse: positive | 512 × 3, float64 | 1,120.0 | 360.0 | 3.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| rad2deg | 1,024 elements | 1,749.6 | 557.7 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,540.0 | 490.0 | 3.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,240.0 | 1,030.0 | 3.15× faster |
| degrees | 1,024 elements | 1,759.2 | 556.5 | 3.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Array protocol: iter | 3 int64 elements | 739.1 | 233.2 | 3.17× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,870.0 | 590.0 | 3.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.5 | 1,400.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,050.5 | 1,900.0 | 3.18× faster |
| reshape | 3 elements | 924.0 | 289.5 | 3.19× faster |
| isposinf | 1,024 elements | 2,560.5 | 802.0 | 3.19× faster |
| fliplr | 3 elements | 468.0 | 146.5 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| intp | scalar 1,024 | 363.5 | 113.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| intp | scalar 3 | 363.0 | 113.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,500.0 | 1,700.0 | 3.24× faster |
| stack | 1,024 elements | 3,265.2 | 1,006.8 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,850.0 | 1,800.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| in-place bitwise or | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| in-place left shift | 1,024 elements | 1,300.5 | 400.0 | 3.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 7,200.0 | 3.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,680.0 | 510.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,150.0 | 3.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,600.0 | 8,350.0 | 3.31× faster |
| Output reuse: clip | 8 × 3, float64 | 2,480.0 | 750.0 | 3.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,290.0 | 390.0 | 3.31× faster |
| int64 | scalar 1,024 | 380.5 | 114.5 | 3.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| count nonzero | 1,024 elements | 954.5 | 286.0 | 3.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 24,100.0 | 7,200.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 4,000.5 | 3.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,559.9 | 10,313.6 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,450.0 | 4,000.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,500.5 | 4,000.0 | 3.38× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,690.0 | 500.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| fliplr | 1,024 elements | 469.0 | 138.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,350.0 | 4,200.5 | 3.42× faster |
| tan | 1,024 elements | 8,360.3 | 2,430.3 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,800.0 | 4,300.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,150.0 | 4,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.5 | 1,300.0 | 3.46× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,200.0 | 4,100.0 | 3.46× faster |
| Array protocol: iter | 1,024 int64 elements | 37,354.0 | 10,776.1 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,750.0 | 4,250.0 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,320.0 | 380.0 | 3.47× faster |
| outer | 1,024 elements | 11,499.7 | 3,305.0 | 3.48× faster |
| array equal | 3 elements | 1,718.0 | 491.5 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| in-place power | 3 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,320.1 | 1,230.1 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,800.5 | 4,200.0 | 3.52× faster |
| trace | 32 × 32 | 1,534.5 | 434.5 | 3.53× faster |
| Output reuse: radians | 512 × 3, float64 | 2,350.0 | 665.0 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,900.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,750.5 | 9,200.0 | 3.56× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,780.1 | 2,465.0 | 3.56× faster |
| searchsorted | 1,024 elements | 14,119.7 | 3,964.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,170.1 | 2,010.0 | 3.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| diff | 1,024 elements | 3,944.6 | 1,098.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.5 | 3,600.0 | 3.61× faster |
| flatnonzero | 3 elements | 1,470.5 | 407.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,400.0 | 3.62× faster |
| Arguments: index range | 512 × 3, float64 | 29,815.4 | 8,240.1 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,100.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,400.0 | 3,700.0 | 3.62× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 19,675.3 | 5,430.1 | 3.62× faster |
| full | 1,024 elements | 1,078.5 | 297.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 3,850.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.5 | 1,100.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.5 | 3,600.0 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,240.0 | 340.0 | 3.65× faster |
| trace | 1 × 3 | 1,501.0 | 411.0 | 3.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 300.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,800.5 | 4,300.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 350.0 | 3.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,235.0 | 1,140.0 | 3.71× faster |
| integer operator.add | 3 elements, int64 | 723.5 | 193.6 | 3.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,700.0 | 9,550.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,100.5 | 4,300.0 | 3.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 3,600.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 939.2 | 248.8 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 4,100.5 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,500.0 | 3.80× faster |
| broadcast shapes | 3 elements | 1,508.0 | 396.5 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,050.0 | 3.81× faster |
| stack | 3 elements | 2,470.2 | 648.4 | 3.81× faster |
| matmul | 3 elements | 804.5 | 210.9 | 3.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,900.0 | 3,900.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,650.0 | 2,000.0 | 3.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 960.1 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| broadcast arrays | 1,024 elements | 1,628.5 | 423.5 | 3.85× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,000.0 | 260.0 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,650.5 | 3,800.0 | 3.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,800.0 | 8,500.0 | 3.86× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,550.0 | 660.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 969.7 | 250.7 | 3.87× faster |
| identity | 2 × 2 | 2,019.5 | 520.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.5 | 3,700.0 | 3.89× faster |
| positive | 1,024 elements | 860.3 | 220.8 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,550.0 | 910.0 | 3.90× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,260.0 | 1,090.1 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,300.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 3,300.0 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 923.5 | 236.2 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 937.9 | 239.7 | 3.91× faster |
| frombuffer.offset | 3 elements | 720.5 | 184.0 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,300.0 | 3.92× faster |
| ravel multi index | 3 elements | 1,038.5 | 264.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,200.0 | 4,100.0 | 3.95× faster |
| frombuffer.offset | 1,024 elements | 725.5 | 183.5 | 3.95× faster |
| distance | 1,024 elements | 3,617.0 | 912.8 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 967.8 | 244.1 | 3.96× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,300.0 | 580.0 | 3.97× faster |
| ix  | 1,024 elements | 2,943.5 | 739.7 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,150.0 | 3,800.0 | 3.99× faster |
| Output reuse: sum | 512 × 3, float64 | 8,900.1 | 2,230.0 | 3.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,600.0 | 3,400.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 955.4 | 238.7 | 4.00× faster |
| moveaxis | 1 × 3 | 3,696.5 | 921.5 | 4.01× faster |
| outer | 3 elements | 1,980.5 | 493.5 | 4.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,650.5 | 3,400.0 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 939.6 | 233.6 | 4.02× faster |
| cumsum | 1,024 elements | 4,561.6 | 1,131.5 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 949.0 | 235.2 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 958.4 | 237.4 | 4.04× faster |
| rollaxis | 16 × 64 | 860.0 | 212.5 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,200.0 | 4.06× faster |
| where | 3 elements | 852.2 | 209.5 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 952.2 | 234.0 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,670.0 | 410.0 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 971.4 | 238.1 | 4.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,040.0 | 990.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,700.0 | 4.08× faster |
| ix  | 3 elements | 2,873.3 | 703.7 | 4.08× faster |
| broadcast shapes | 1,024 elements | 1,491.5 | 364.5 | 4.09× faster |
| Array method: sum | 3 elements | 661.3 | 161.6 | 4.09× faster |
| integer operator.matmul | 3 elements, int64 | 782.5 | 190.8 | 4.10× faster |
| 3D vector addition | indexed row, tuple as right operand | 965.5 | 235.4 | 4.10× faster |
| Array method: any | 1,024 elements | 1,952.0 | 475.5 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,200.0 | 3,700.0 | 4.11× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,400.1 | 1,070.0 | 4.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,930.4 | 7,260.1 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 978.0 | 237.2 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,650.5 | 400.0 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 976.2 | 235.9 | 4.14× faster |
| 3D vector addition | existing row, tuple as left operand | 746.1 | 180.1 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 982.2 | 237.0 | 4.14× faster |
| interp.unordered | 1,024 elements | 56,603.2 | 13,591.7 | 4.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 970.9 | 232.7 | 4.17× faster |
| moveaxis | 16 × 64 | 3,669.0 | 878.5 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 753.5 | 180.2 | 4.18× faster |
| identity | 32 × 32 | 2,513.5 | 600.5 | 4.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,700.0 | 1,600.0 | 4.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 1,510.0 | 360.0 | 4.19× faster |
| 2D vector addition | existing row, tuple as left operand | 756.3 | 179.5 | 4.21× faster |
| rollaxis | 1 × 3 | 897.0 | 212.5 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D vector addition | existing row, tuple as right operand | 751.6 | 177.4 | 4.24× faster |
| vecdot | 3 elements | 746.0 | 176.0 | 4.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,705.1 | 2,760.0 | 4.24× faster |
| broadcast arrays | 3 elements | 1,677.5 | 395.0 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as left operand | 752.2 | 177.1 | 4.25× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| full like | 1,024 elements | 1,388.0 | 326.5 | 4.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,835.0 | 900.0 | 4.26× faster |
| diff | 3 elements | 2,734.5 | 640.5 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,405.1 | 1,030.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as left operand | 773.6 | 180.1 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 755.5 | 175.5 | 4.30× faster |
| 2D vector cross product | pre-existing rows | 513.4 | 118.9 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 781.1 | 179.3 | 4.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 782.2 | 179.2 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.8 | 174.0 | 4.37× faster |
| hstack | 1,024 elements | 2,739.4 | 623.4 | 4.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| Arguments: searchsorted right | 8 elements | 1,210.0 | 275.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,150.0 | 4.43× faster |
| linspace: dtype=int64 | 512 samples | 8,340.1 | 1,880.0 | 4.44× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 765.1 | 172.3 | 4.44× faster |
| 3D vector addition | existing row, tuple as right operand | 786.9 | 175.9 | 4.47× faster |
| all | 1,024 elements | 2,915.1 | 651.6 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 784.5 | 175.3 | 4.48× faster |
| fabs | 1,024 elements | 1,882.0 | 420.5 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 770.8 | 171.8 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,350.5 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 795.4 | 175.1 | 4.54× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,590.0 | 570.0 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,685.1 | 810.0 | 4.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.5 | 1,000.0 | 4.55× faster |
| ones | 1,024 elements | 1,303.0 | 286.1 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 798.1 | 174.9 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.5 | 1,500.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| full | 3 elements | 770.5 | 168.5 | 4.57× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,580.0 | 780.0 | 4.59× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,800.0 | 5,400.5 | 4.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,740.5 | 7,550.1 | 4.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,570.0 | 340.0 | 4.62× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 4,110.0 | 890.0 | 4.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,620.1 | 350.0 | 4.63× faster |
| take | 3 elements | 1,314.0 | 283.0 | 4.64× faster |
| Arguments: searchsorted right | 512 elements | 1,490.0 | 320.0 | 4.66× faster |
| unique: return index | 512 elements | 14,460.2 | 3,100.1 | 4.66× faster |
| unique: return counts | 512 elements | 14,320.2 | 3,070.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,130.0 | 670.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.5 | 650.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,595.1 | 1,380.0 | 4.78× faster |
| Output reuse: var | 512 × 3, float64 | 28,635.4 | 5,990.1 | 4.78× faster |
| Output reuse: std | 512 × 3, float64 | 30,220.4 | 6,315.1 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.5 | 1,400.0 | 4.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| expand dims | 3 elements | 2,018.0 | 421.5 | 4.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,630.0 | 340.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,465.1 | 510.1 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.5 | 1,200.0 | 4.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,940.2 | 2,470.1 | 4.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,065.0 | 840.1 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,635.1 | 750.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,400.0 | 700.0 | 4.86× faster |
| cross | 1,024 × 3 | 32,056.4 | 6,589.2 | 4.86× faster |
| array | 1,024 elements | 28,996.9 | 5,952.9 | 4.87× faster |
| radians | 1,024 elements | 1,747.0 | 358.5 | 4.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,000.0 | 4.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,220.0 | 860.0 | 4.91× faster |
| deg2rad | 1,024 elements | 1,778.8 | 361.9 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.5 | 600.0 | 4.92× faster |
| indices | 32 × 32 | 3,973.6 | 808.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 650.5 | 4.92× faster |
| full like | 3 elements | 1,060.5 | 215.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| expand dims | 1,024 elements | 2,130.0 | 432.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 1,400.0 | 4.96× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,901.0 | 5,000.0 | 4.98× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,490.1 | 700.0 | 4.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 240.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| broadcast to | 3 elements | 3,030.0 | 603.5 | 5.02× faster |
| repeat | 3 elements | 1,164.0 | 230.0 | 5.06× faster |
| dot | 3 elements | 668.3 | 132.0 | 5.06× faster |
| inner | 3 elements | 813.0 | 160.5 | 5.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 12,060.1 | 2,380.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 690.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.5 | 650.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 10,180.1 | 2,000.1 | 5.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,135.0 | 810.0 | 5.10× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,565.0 | 500.0 | 5.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,865.0 | 750.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,650.1 | 1,465.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| broadcast to | 1,024 elements | 3,126.0 | 597.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 900.0 | 5.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,990.1 | 1,700.1 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 1,280.1 | 240.0 | 5.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,915.1 | 730.0 | 5.36× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,310.0 | 430.0 | 5.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| Arguments: unique equal nan | 512 elements | 15,410.2 | 2,860.0 | 5.39× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.1 | 770.0 | 5.43× faster |
| meshgrid | two 32-element vectors | 17,515.7 | 3,223.5 | 5.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,965.1 | 1,280.0 | 5.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| zeros like: dtype=float | 512 elements | 1,560.0 | 285.0 | 5.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| in-place mod | 3 elements | 2,750.0 | 500.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,550.5 | 4,100.0 | 5.50× faster |
| Arguments: std ddof | 512 × 3, float64 | 34,790.5 | 6,325.1 | 5.50× faster |
| determinant | 32 × 32 | 10,742.1 | 1,952.1 | 5.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,795.2 | 1,960.0 | 5.51× faster |
| Arguments: var correction | 512 × 3, float64 | 33,075.4 | 6,005.0 | 5.51× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,225.4 | 6,210.1 | 5.51× faster |
| linalg.det | 32 × 32 | 10,829.7 | 1,964.2 | 5.51× faster |
| Output reuse: mean | 512 × 3, float64 | 12,190.1 | 2,210.1 | 5.52× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,320.1 | 420.0 | 5.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 1,220.1 | 220.0 | 5.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,720.1 | 310.0 | 5.55× faster |
| Arguments: index range | 8 × 3, float64 | 3,390.0 | 610.0 | 5.56× faster |
| operator.matmul | 3 elements | 822.5 | 147.5 | 5.58× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,730.0 | 310.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,350.5 | 600.0 | 5.58× faster |
| Arguments: std correction | 512 × 3, float64 | 34,290.5 | 6,110.1 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.5 | 1,100.0 | 5.64× faster |
| Array method: all | 3 elements | 1,326.6 | 235.2 | 5.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,215.0 | 570.0 | 5.64× faster |
| zeros like: dtype=int | 8 elements | 1,300.0 | 230.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,250.5 | 1,100.0 | 5.68× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 45,601.0 | 8,000.0 | 5.70× faster |
| ones like | 1,024 elements | 1,668.0 | 291.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 33,105.4 | 5,780.1 | 5.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,720.1 | 300.0 | 5.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| around | 3 elements | 1,376.5 | 237.5 | 5.80× faster |
| Array method: mean | 1,024 elements | 3,525.0 | 607.5 | 5.80× faster |
| Arguments: var ddof | 512 × 3, float64 | 33,615.5 | 5,790.1 | 5.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 16,625.2 | 2,840.0 | 5.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 64,960.9 | 11,085.1 | 5.86× faster |
| 2D vector dot product | pre-existing rows | 617.2 | 105.0 | 5.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 70,086.0 | 11,920.2 | 5.88× faster |
| 3D vector dot product | pre-existing rows | 616.3 | 104.5 | 5.90× faster |
| linspace: dtype=float64 | 512 samples | 6,575.1 | 1,105.0 | 5.95× faster |
| std | 1,024 elements | 13,745.7 | 2,303.0 | 5.97× faster |
| ptp | 3 elements | 2,252.0 | 376.0 | 5.99× faster |
| ravel multi index | 1,024 elements | 5,033.1 | 839.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,950.5 | 3,600.0 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,490.9 | 10,895.1 | 6.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,685.1 | 430.0 | 6.24× faster |
| random.uniform | 3 elements | 2,041.0 | 326.5 | 6.25× faster |
| zeros like: dtype=int | 512 elements | 1,570.0 | 250.0 | 6.28× faster |
| Arguments: array split axis | 512 × 3, float64 | 9,395.1 | 1,490.1 | 6.31× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,085.2 | 2,230.0 | 6.32× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,610.1 | 1,040.0 | 6.36× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 49,901.0 | 7,800.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Array protocol: contains | 1,024 int64 elements | 2,237.0 | 349.1 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,365.0 | 830.0 | 6.46× faster |
| 2D vector squared length | pre-existing rows | 673.6 | 103.3 | 6.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 13,050.0 | 2,000.0 | 6.53× faster |
| sum | 1,024 elements | 2,161.2 | 331.1 | 6.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 67,575.9 | 10,315.2 | 6.55× faster |
| Arguments: interp period | 8 elements | 10,320.1 | 1,570.0 | 6.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,080.1 | 770.0 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 3D vector squared length | pre-existing rows | 678.7 | 102.7 | 6.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,720.0 | 260.1 | 6.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,440.9 | 10,790.2 | 6.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,130.0 | 770.0 | 6.66× faster |
| ones | 3 elements | 962.5 | 143.5 | 6.71× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,630.1 | 240.0 | 6.79× faster |
| meshgrid | two 3-element vectors | 16,048.2 | 2,350.0 | 6.83× faster |
| squared length | 3 elements | 703.8 | 102.5 | 6.87× faster |
| isneginf | 3 elements | 1,454.0 | 211.5 | 6.87× faster |
| Output reuse: amin | 8 × 3, float64 | 2,495.1 | 360.0 | 6.93× faster |
| argmax | 3 elements | 1,465.5 | 210.5 | 6.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| argmin | 3 elements | 1,522.5 | 217.5 | 7.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,120.0 | 730.0 | 7.01× faster |
| Output reuse: sum | 8 × 3, float64 | 2,320.1 | 330.0 | 7.03× faster |
| Output reuse: prod | 512 × 3, float64 | 8,580.1 | 1,220.0 | 7.03× faster |
| diagflat | 32 elements | 4,794.1 | 678.5 | 7.07× faster |
| Output reuse: prod | 8 × 3, float64 | 2,200.0 | 310.0 | 7.10× faster |
| Array method: mean | 3 elements | 3,104.5 | 435.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| ones like | 3 elements | 1,318.0 | 184.5 | 7.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 2,000.0 | 7.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,865.0 | 260.0 | 7.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,175.1 | 1,000.0 | 7.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 4,030.1 | 560.1 | 7.20× faster |
| linspace: dtype=bool | 512 samples | 7,345.1 | 1,020.0 | 7.20× faster |
| Output reuse: amax | 512 × 3, float64 | 18,160.3 | 2,520.1 | 7.21× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,335.1 | 740.0 | 7.21× faster |
| Output reuse: amin | 512 × 3, float64 | 18,220.2 | 2,525.0 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 400.0 | 7.25× faster |
| argwhere | 1,024 elements | 6,529.9 | 900.0 | 7.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 4,010.1 | 550.0 | 7.29× faster |
| nansum | 1,024 elements, finite/NaN | 8,687.6 | 1,175.0 | 7.39× faster |
| zeros like | 1,024 elements | 1,502.9 | 202.0 | 7.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,385.3 | 2,580.0 | 7.51× faster |
| zeros like | 3 elements | 1,121.9 | 148.9 | 7.53× faster |
| Output reuse: amax | 8 × 3, float64 | 2,495.1 | 330.0 | 7.56× faster |
| argsort | 3 elements, non-monotonic | 1,730.5 | 227.5 | 7.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,420.3 | 2,550.0 | 7.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,310.3 | 3,560.1 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,400.0 | 700.0 | 7.71× faster |
| diagflat | 3 elements | 4,606.1 | 595.5 | 7.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| searchsorted | 3 elements | 1,250.0 | 160.0 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| hstack | 3 elements | 1,986.9 | 253.4 | 7.84× faster |
| Output reuse: all | 8 × 3, float64 | 2,370.0 | 300.0 | 7.90× faster |
| linspace: endpoint=False | 512 samples | 5,490.1 | 690.0 | 7.96× faster |
| Output reuse: any | 8 × 3, float64 | 2,400.0 | 300.0 | 8.00× faster |
| Array protocol: repr | 1,024 int64 elements | 43,628.8 | 5,399.0 | 8.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,920.1 | 730.0 | 8.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 500.0 | 8.20× faster |
| round | 3 elements | 1,324.1 | 160.3 | 8.26× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,395.0 | 410.0 | 8.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,645.1 | 920.0 | 8.31× faster |
| indices | 2 × 2 | 2,867.0 | 343.5 | 8.35× faster |
| linspace | 1,024 elements | 6,533.5 | 781.9 | 8.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 1,700.0 | 8.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 1,700.0 | 8.41× faster |
| prod | 3 elements | 1,729.0 | 205.5 | 8.41× faster |
| linspace: retstep=True | 512 samples | 6,070.1 | 720.0 | 8.43× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,480.8 | 7,050.1 | 8.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,665.7 | 7,070.1 | 8.44× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,770.0 | 680.0 | 8.49× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,725.1 | 320.0 | 8.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 57,960.8 | 6,800.1 | 8.52× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,860.9 | 7,240.1 | 8.54× faster |
| linspace: dtype=int64 | 8 samples | 6,855.1 | 800.0 | 8.57× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,665.1 | 660.0 | 8.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 56,950.8 | 6,625.1 | 8.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,960.0 | 225.0 | 8.71× faster |
| cumsum | 3 elements | 1,974.5 | 226.5 | 8.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,890.7 | 6,730.0 | 8.75× faster |
| tile | 1,024 elements | 4,541.6 | 518.5 | 8.76× faster |
| isposinf | 3 elements | 1,786.0 | 203.0 | 8.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,590.9 | 7,645.1 | 8.84× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,070.1 | 680.0 | 8.93× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,340.0 | 260.1 | 9.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 68,105.9 | 7,570.1 | 9.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,920.8 | 6,660.1 | 9.00× faster |
| isclose | 1,024 elements | 22,992.3 | 2,550.0 | 9.02× faster |
| interp.periodic | 3 elements | 11,938.7 | 1,312.0 | 9.10× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,500.8 | 6,710.1 | 9.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,355.8 | 6,665.1 | 9.21× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,390.4 | 3,580.1 | 9.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,660.8 | 6,570.1 | 9.39× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,065.1 | 965.0 | 9.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,095.8 | 6,470.1 | 9.44× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,900.0 | 2,950.5 | 9.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 68,655.9 | 7,170.1 | 9.58× faster |
| clip | 3 elements | 2,485.3 | 253.8 | 9.79× faster |
| unique: return index | 8 elements | 5,700.1 | 580.0 | 9.83× faster |
| mean | 1,024 elements | 3,953.6 | 401.5 | 9.85× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,370.1 | 240.0 | 9.88× faster |
| 3D vector squared distance | pre-existing rows | 1,117.3 | 113.1 | 9.88× faster |
| squared distance | 3 elements | 1,125.0 | 113.7 | 9.89× faster |
| amax | 3 elements | 1,737.7 | 174.2 | 9.98× faster |
| 2D vector squared distance | pre-existing rows | 1,122.5 | 112.3 | 10.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,440.1 | 440.0 | 10.09× faster |
| any | 3 elements | 2,519.0 | 249.5 | 10.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,430.0 | 240.0 | 10.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,450.5 | 10.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,785.8 | 6,030.1 | 10.25× faster |
| Output reuse: any | 512 × 3, float64 | 7,670.1 | 745.1 | 10.29× faster |
| cumprod | 3 elements | 1,872.6 | 180.6 | 10.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,610.0 | 250.0 | 10.44× faster |
| amin | 3 elements | 1,754.6 | 167.8 | 10.46× faster |
| Arguments: index memoryview | 512 × 3, float64 | 13,680.2 | 1,290.0 | 10.60× faster |
| any | 1,024 elements | 2,887.0 | 272.0 | 10.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,610.1 | 340.0 | 10.62× faster |
| Arguments: unique options | 512 elements | 40,035.5 | 3,770.1 | 10.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,635.0 | 340.1 | 10.69× faster |
| linspace: dtype=float64 | 8 samples | 5,995.1 | 560.0 | 10.71× faster |
| Output reuse: all | 512 × 3, float64 | 8,385.2 | 780.0 | 10.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,300.0 | 10.77× faster |
| determinant | 3 × 3 | 3,290.5 | 304.0 | 10.82× faster |
| linspace: dtype=bool | 8 samples | 6,490.1 | 590.0 | 11.00× faster |
| linalg.det | 3 × 3 | 3,350.3 | 304.1 | 11.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.5 | 1,300.0 | 11.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,575.2 | 1,120.0 | 11.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,601.0 | 1,300.0 | 11.23× faster |
| sum | 3 elements | 1,836.4 | 163.3 | 11.25× faster |
| linspace: retstep=True | 8 samples | 5,450.1 | 480.0 | 11.35× faster |
| unique with inverse indices | 512 elements, int64, reversed | 33,001.0 | 2,900.0 | 11.38× faster |
| linspace: endpoint=False | 8 samples | 5,060.0 | 440.0 | 11.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 1,200.0 | 11.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 400.0 | 11.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,660.3 | 2,180.1 | 11.77× faster |
| allclose | 1,024 elements | 26,377.3 | 2,230.5 | 11.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,520.1 | 380.1 | 11.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,300.5 | 1,200.0 | 11.92× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,150.0 | 260.0 | 12.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,485.4 | 2,175.1 | 12.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 26,825.3 | 2,160.1 | 12.42× faster |
| 3D vector distance | pre-existing rows | 2,067.7 | 165.6 | 12.49× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,750.0 | 380.0 | 12.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,390.1 | 190.0 | 12.58× faster |
| linalg.norm | 3 elements | 1,508.5 | 119.5 | 12.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,200.0 | 12.67× faster |
| 2D vector distance | pre-existing rows | 2,057.3 | 161.6 | 12.73× faster |
| 2D vector length (norm) | pre-existing rows | 1,504.5 | 118.0 | 12.75× faster |
| 3D vector length (norm) | pre-existing rows | 1,523.7 | 119.3 | 12.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 1,200.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,150.0 | 13.22× faster |
| mean | 3 elements | 3,393.5 | 256.0 | 13.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,950.5 | 1,200.0 | 13.29× faster |
| unravel index | 1,024 elements | 15,023.7 | 1,093.5 | 13.74× faster |
| distance | 3 elements | 2,410.4 | 174.6 | 13.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,900.1 | 280.0 | 13.93× faster |
| all | 3 elements | 2,413.3 | 172.3 | 14.01× faster |
| nansum | 3 elements, finite/NaN | 4,952.6 | 341.5 | 14.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,535.3 | 1,440.0 | 14.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 900.0 | 15.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.5 | 900.0 | 15.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| roll | 1,024 elements | 10,221.6 | 669.5 | 15.27× faster |
| normalize | 3 elements | 2,284.2 | 149.6 | 15.27× faster |
| Output reuse: mean | 8 × 3, float64 | 5,120.0 | 335.0 | 15.28× faster |
| argwhere | 3 elements | 3,106.9 | 203.0 | 15.30× faster |
| Output reuse: var | 8 × 3, float64 | 10,710.1 | 690.0 | 15.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 17,850.5 | 1,150.0 | 15.52× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,415.1 | 220.0 | 15.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 850.0 | 16.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,875.0 | 240.0 | 16.15× faster |
| 2D vector normalization | pre-existing rows | 2,398.7 | 148.5 | 16.15× faster |
| 3D vector normalization | pre-existing rows | 2,430.7 | 148.2 | 16.40× faster |
| Output reuse: std | 8 × 3, float64 | 11,450.1 | 690.0 | 16.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,150.0 | 850.0 | 16.65× faster |
| tile | 3 elements | 3,910.1 | 234.0 | 16.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,200.0 | 900.0 | 16.89× faster |
| linspace | 3 elements | 5,202.0 | 304.4 | 17.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,550.0 | 900.0 | 17.28× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,935.1 | 340.0 | 17.46× faster |
| roll | 3 elements | 9,299.1 | 525.5 | 17.70× faster |
| Array protocol: contains | 3 int64 elements | 1,775.5 | 99.7 | 17.81× faster |
| nanmax | 3 elements, finite/NaN | 3,257.0 | 182.0 | 17.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 700.0 | 18.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.5 | 800.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,050.0 | 800.0 | 18.81× faster |
| nanmin | 3 elements, finite/NaN | 3,374.0 | 177.5 | 19.01× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,970.2 | 560.0 | 19.59× faster |
| unique: axis=0, return counts | 512 × 2 | 230,443.0 | 11,520.1 | 20.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 425,595.7 | 20,880.3 | 20.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 600.0 | 21.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,500.2 | 540.0 | 21.30× faster |
| random.randint | 3 elements | 6,885.1 | 321.5 | 21.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| unique: axis=0, return index | 512 × 2 | 243,998.2 | 11,040.2 | 22.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| unique: return counts | 8 elements | 11,110.2 | 495.0 | 22.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 18,835.2 | 830.0 | 22.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 267,608.6 | 11,650.1 | 22.97× faster |
| Arguments: unique equal nan | 8 elements | 12,465.1 | 540.0 | 23.08× faster |
| Arguments: var correction | 8 × 3, float64 | 13,080.2 | 520.0 | 25.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,250.5 | 600.0 | 25.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,745.2 | 530.0 | 25.93× faster |
| unique with inverse indices | 8 elements, float64, reversed | 18,500.0 | 700.0 | 26.43× faster |
| unique | 3 elements | 8,600.0 | 324.2 | 26.53× faster |
| Arguments: unique options | 8 elements | 21,630.3 | 810.0 | 26.70× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,450.3 | 800.0 | 26.81× faster |
| Arguments: std correction | 8 × 3, float64 | 13,805.2 | 510.0 | 27.07× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,650.5 | 600.0 | 27.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 18,450.0 | 650.0 | 28.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 13,680.2 | 480.0 | 28.50× faster |
| isclose | 3 elements | 17,819.7 | 622.0 | 28.65× faster |
| std | 3 elements | 11,652.6 | 365.5 | 31.88× faster |
| allclose | 3 elements | 21,776.8 | 386.5 | 56.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 56,170.7 | 960.0 | 58.51× faster |
| unique: axis=0, return index | 8 × 2 | 43,505.6 | 700.0 | 62.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 61,710.8 | 900.0 | 68.57× faster |
| unique: axis=0, return counts | 8 × 2 | 50,070.7 | 710.0 | 70.52× faster |
| cross | 3 elements | 23,015.3 | 175.0 | 131.52× faster |
| 3D vector cross product | pre-existing rows | 21,153.8 | 149.4 | 141.59× faster |
| Array protocol: repr | 3 int64 elements | 34,834.9 | 166.8 | 208.84× faster |
| coplanar | 4 points | 29,290.9 | 77.0 | 380.40× faster |
| coplanar | 1,024 points | 1,339,610.7 | 1,622.0 | 825.90× faster |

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
