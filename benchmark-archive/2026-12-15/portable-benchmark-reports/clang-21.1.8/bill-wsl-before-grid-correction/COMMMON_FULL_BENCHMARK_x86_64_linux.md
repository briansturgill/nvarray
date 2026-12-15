# nvarray common-path full benchmark (x86_64, linux)

Measured on `bill-wsl` with Clang 21.1.8 and NumPy 2.5.5 from the `integration/shared-transcendentals` worktree. This run includes the Linux x86-64 binary64 detection fix (source archive SHA-256 prefix `d5e1926f26c3`).

**2026-12-14 20:11 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1885/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.81× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 900.0 | 2,850.1 | 3.17× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 880.0 | 2,540.0 | 2.89× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 840.0 | 2,370.0 | 2.82× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 860.0 | 2,350.0 | 2.73× slower |
| ceil **NumPy wins** | 1,024 elements | 693.3 | 1,866.9 | 2.69× slower |
| trunc **NumPy wins** | 1,024 elements | 839.5 | 2,169.5 | 2.58× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,440.0 | 3,640.0 | 2.53× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,450.0 | 3,650.1 | 2.52× slower |
| floor **NumPy wins** | 1,024 elements | 685.6 | 1,548.8 | 2.26× slower |
| rint **NumPy wins** | 1,024 elements | 802.0 | 1,778.5 | 2.22× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,440.0 | 3,110.1 | 2.16× slower |
| fmin.different **NumPy wins** | 1,024 elements | 724.0 | 1,542.5 | 2.13× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,510.0 | 3,185.0 | 2.11× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,105.3 | 41,275.4 | 1.96× slower |
| minimum **NumPy wins** | 1,024 elements | 780.1 | 1,415.5 | 1.81× slower |
| maximum **NumPy wins** | 1,024 elements | 773.1 | 1,399.8 | 1.81× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 740.0 | 1,330.0 | 1.80× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,580.0 | 2,800.0 | 1.77× slower |
| power **NumPy wins** | 1,024 elements | 14,515.7 | 25,559.8 | 1.76× slower |
| pow **NumPy wins** | 1,024 elements | 14,458.2 | 25,362.3 | 1.75× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,050.1 | 15,700.1 | 1.73× slower |
| fmin **NumPy wins** | 1,024 elements | 888.5 | 1,502.0 | 1.69× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,510.5 | 4,157.1 | 1.66× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,852.6 | 10,993.1 | 1.60× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,265.1 | 14,705.2 | 1.59× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,380.1 | 2,170.1 | 1.57× slower |
| fmax **NumPy wins** | 1,024 elements | 962.0 | 1,496.0 | 1.56× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,520.1 | 13,170.1 | 1.55× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,870.0 | 2,860.1 | 1.53× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,610.0 | 2,410.0 | 1.50× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,700.0 | 26,100.0 | 1.47× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,885.2 | 30,640.3 | 1.47× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,460.1 | 18,115.2 | 1.45× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,770.2 | 19,830.2 | 1.44× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,500.0 | 25,101.0 | 1.43× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,940.5 | 4,174.4 | 1.42× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,435.1 | 16,160.1 | 1.41× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,901.0 | 23,500.0 | 1.39× slower |
| arctan **NumPy wins** | 1,024 elements | 6,803.6 | 9,409.1 | 1.38× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,901.0 | 21,501.0 | 1.35× slower |
| isnan **NumPy wins** | 1,024 elements | 752.0 | 1,015.5 | 1.35× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,335.1 | 9,810.1 | 1.34× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,201.0 | 23,000.0 | 1.34× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,900.0 | 18,050.5 | 1.30× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,250.0 | 17,000.0 | 1.28× slower |
| arccos **NumPy wins** | 1,024 elements | 6,849.1 | 8,748.8 | 1.28× slower |
| log **NumPy wins** | 1,024 elements | 5,140.6 | 6,550.6 | 1.27× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,601.0 | 21,050.5 | 1.27× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,155.4 | 1,449.2 | 1.25× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,800.0 | 18,550.5 | 1.25× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,701.0 | 18,400.0 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,400.5 | 20,200.5 | 1.23× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 744.7 | 912.6 | 1.23× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,520.1 | 9,210.1 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 18,000.0 | 1.22× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 770.0 | 930.0 | 1.21× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.5 | 16,600.0 | 1.20× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 731.9 | 875.2 | 1.20× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 733.2 | 872.3 | 1.19× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 736.0 | 875.3 | 1.19× slower |
| log2 **NumPy wins** | 1,024 elements | 5,711.6 | 6,755.1 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,184.1 | 7,294.6 | 1.18× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 780.0 | 920.0 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,700.0 | 1.17× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,750.5 | 21,900.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 7,650.0 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,100.5 | 17,500.0 | 1.16× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,900.0 | 21,800.0 | 1.15× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 783.0 | 902.2 | 1.15× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,635.0 | 1,880.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,701.0 | 18,000.0 | 1.15× slower |
| right shift **NumPy wins** | 1,024 elements | 877.0 | 1,005.3 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,100.0 | 18,400.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,600.0 | 20,100.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,350.5 | 19,800.0 | 1.14× slower |
| argmin **NumPy wins** | 1,024 elements | 1,776.0 | 2,025.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,350.5 | 17,500.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 17,700.0 | 1.13× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,220.1 | 11,590.2 | 1.13× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 779.5 | 877.7 | 1.13× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 900.0 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,100.0 | 18,100.0 | 1.12× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 894.9 | 1,002.2 | 1.12× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 794.7 | 889.5 | 1.12× slower |
| log1p **NumPy wins** | 1,024 elements | 7,972.1 | 8,835.6 | 1.11× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 799.6 | 886.2 | 1.11× slower |
| arctan2 **NumPy wins** | 1,024 elements | 15,710.2 | 17,408.2 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,900.0 | 19,800.5 | 1.11× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| argmax **NumPy wins** | 1,024 elements | 1,809.0 | 1,964.0 | 1.09× slower |
| vecdot **NumPy wins** | 1,024 elements | 850.5 | 909.0 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,878.5 | 1,990.7 | 1.06× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,500.0 | 15,350.5 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,695.2 | 17,625.2 | 1.06× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,500.0 | 15,201.0 | 1.05× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,050.0 | 1,100.0 | 1.05× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,560.0 | 1,610.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 125.0 | 128.5 | 1.03× slower |
| sqrt out **NumPy wins** | 512 elements | 830.0 | 850.1 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 125.0 | 128.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 125.0 | 128.0 | 1.02× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,904.6 | 6,046.1 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 5,308.6 | 5,413.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 126.0 | 128.0 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 964.1 | 974.9 | 1.01× slower |
| Array method: max **NumPy wins** | 1,024 elements | 893.0 | 902.2 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,750.5 | 20,900.0 | 1.01× slower |
| Array method: min **NumPy wins** | 1,024 elements | 894.8 | 900.3 | 1.01× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 2,000.0 | same speed |
| isfinite | 1,024 elements | 778.5 | 778.0 | 1.00× faster |
| divide | 1,024 elements | 1,009.5 | 999.2 | 1.01× faster |
| Array method: tolist | 3 elements | 209.2 | 207.0 | 1.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,690.1 | 4,640.0 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,150.5 | 20,900.0 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,130.1 | 7,990.1 | 1.02× faster |
| isinf | 1,024 elements | 767.5 | 754.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 5,550.5 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,850.0 | 13,400.0 | 1.03× faster |
| Array method: tolist | 1,024 elements | 25,270.3 | 24,304.3 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,385.0 | 2,290.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 138,453.5 | 132,633.5 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,100.0 | 13,500.0 | 1.04× faster |
| left shift | 1,024 elements | 772.7 | 739.1 | 1.05× faster |
| integer equal | 1,024 elements, int64 | 691.6 | 657.7 | 1.05× faster |
| integer not equal | 1,024 elements, int64 | 702.6 | 667.8 | 1.05× faster |
| power | 3 elements | 438.2 | 415.4 | 1.05× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| pow | 3 elements | 437.9 | 413.3 | 1.06× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 500.0 | 1.06× faster |
| sign | 1,024 elements | 1,282.3 | 1,208.1 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 5,350.5 | 1.07× faster |
| Output reuse: arctan | 8 × 3, float64 | 555.0 | 520.0 | 1.07× faster |
| Array protocol: len | 3 int64 elements | 96.8 | 90.5 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 116,301.8 | 108,598.7 | 1.07× faster |
| Array method: tolist.rows | 3 × 3 float64 | 325.5 | 303.5 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 7,375.1 | 6,820.1 | 1.08× faster |
| Array protocol: len | 1,024 int64 elements | 96.9 | 89.5 | 1.08× faster |
| less equal | 1,024 elements | 626.7 | 578.8 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 185.0 | 170.0 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 185.0 | 170.0 | 1.09× faster |
| Output reuse: clip | 512 × 3, float64 | 3,180.0 | 2,910.0 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 5,200.0 | 1.10× faster |
| Output reuse: power | 8 × 3, float64 | 1,020.0 | 930.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,300.0 | 8,450.0 | 1.10× faster |
| random.uniform | 1,024 elements | 8,078.6 | 7,340.1 | 1.10× faster |
| less | 1,024 elements | 621.0 | 563.4 | 1.10× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.0 | 510.1 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 457.2 | 411.8 | 1.11× faster |
| logical not | 1,024 elements | 1,140.7 | 1,024.4 | 1.11× faster |
| integer operator.equal | 1,024 elements, int64 | 733.8 | 657.1 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Output reuse: cos | 512 × 3, float64 | 8,575.1 | 7,670.1 | 1.12× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 535.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 5,700.0 | 1.12× faster |
| divmod | 1,024 elements | 9,669.3 | 8,597.7 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: log2 | 8 × 3, float64 | 540.0 | 480.0 | 1.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| logical xor | 1,024 elements | 1,813.8 | 1,605.3 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 14,600.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 5,300.0 | 1.13× faster |
| Array method: tobytes | 3 elements | 155.9 | 137.4 | 1.13× faster |
| operator.left shift | 1,024 elements | 827.3 | 726.6 | 1.14× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,990.1 | 5,260.1 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 175.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 113,077.2 | 98,851.6 | 1.14× faster |
| equal | 1,024 elements | 635.7 | 555.5 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 756.8 | 660.3 | 1.15× faster |
| greater | 1,024 elements | 652.9 | 568.7 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 5,550.0 | 1.15× faster |
| Output reuse: sin | 512 × 3, float64 | 8,660.1 | 7,500.1 | 1.15× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 880.0 | 760.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 324.5 | 280.0 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| Array method: transpose | 3 elements | 325.0 | 278.5 | 1.17× faster |
| interp | 1,024 elements | 6,584.6 | 5,637.6 | 1.17× faster |
| remainder | 1,024 elements | 7,599.3 | 6,499.4 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 14,600.0 | 1.17× faster |
| not equal | 1,024 elements | 642.1 | 547.6 | 1.17× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 450.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 5,300.0 | 1.19× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 580.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 91,324.0 | 76,739.3 | 1.19× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,000.0 | 14,250.5 | 1.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 4,600.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,100.0 | 14,300.0 | 1.20× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 710.0 | 1.20× faster |
| Output reuse: less | 512 × 3, float64 | 910.0 | 760.0 | 1.20× faster |
| greater equal | 1,024 elements | 672.9 | 561.5 | 1.20× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 920.0 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,900.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 242.5 | 200.5 | 1.21× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,320.0 | 1,090.0 | 1.21× faster |
| floor divide | 1,024 elements | 8,765.4 | 7,237.2 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,805.0 | 3,955.1 | 1.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| round | 1,024 elements | 2,052.5 | 1,682.7 | 1.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 500.0 | 1.22× faster |
| mod | 3 elements | 408.6 | 334.6 | 1.22× faster |
| mod | 1,024 elements | 7,857.6 | 6,431.9 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 450.0 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 450.0 | 1.22× faster |
| Output reuse: equal | 512 × 3, float64 | 930.0 | 760.0 | 1.22× faster |
| around | 1,024 elements | 2,002.0 | 1,635.0 | 1.22× faster |
| remainder | 3 elements | 417.5 | 340.7 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: greater | 512 × 3, float64 | 910.0 | 740.0 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 2,800.0 | 1.23× faster |
| size | 1,024 elements | 373.0 | 302.0 | 1.24× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| around.decimals | 1,024 elements | 4,827.6 | 3,907.5 | 1.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 750.0 | 1.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.1 | 750.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 262.8 | 211.7 | 1.24× faster |
| bincount | 1,024 elements | 1,543.0 | 1,242.5 | 1.24× faster |
| trunc | 3 elements | 492.5 | 396.0 | 1.24× faster |
| log10 | 1,024 elements | 8,699.6 | 6,972.6 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,400.0 | 9,100.0 | 1.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,500.5 | 17,901.0 | 1.26× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,100.0 | 1.26× faster |
| round.decimals | 1,024 elements | 4,857.6 | 3,850.0 | 1.26× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,415.1 | 3,475.1 | 1.27× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,835.1 | 9,315.1 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,835.2 | 13,100.2 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 520.0 | 1.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,200.0 | 17,950.5 | 1.29× faster |
| sin out | 512 elements | 3,380.1 | 2,590.0 | 1.31× faster |
| Array method: ravel | 3 elements | 187.1 | 143.0 | 1.31× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,040.0 | 3,065.0 | 1.32× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,450.0 | 1,100.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 187.4 | 140.7 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,200.0 | 1.33× faster |
| iterable | 1,024 elements | 418.0 | 313.5 | 1.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,955.7 | 15,712.7 | 1.33× faster |
| sin | 1,024 elements | 6,792.3 | 5,083.3 | 1.34× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| Output reuse: floor divide | 8 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| floor divide | 3 elements | 429.2 | 318.4 | 1.35× faster |
| square | 3 elements | 494.5 | 366.5 | 1.35× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: tan | 512 × 3, float64 | 11,020.2 | 8,120.1 | 1.36× faster |
| cos | 1,024 elements | 6,895.2 | 5,069.5 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,350.0 | 2,450.0 | 1.37× faster |
| sinh | 1,024 elements | 13,319.1 | 9,691.6 | 1.37× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,500.0 | 1,090.0 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 789.0 | 573.1 | 1.38× faster |
| signbit | 1,024 elements | 688.0 | 499.0 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 31,400.0 | 22,700.0 | 1.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,650.0 | 4,800.0 | 1.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,040.0 | 750.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,970.2 | 8,600.1 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 430.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| fromiter | 1,024 elements | 21,024.2 | 14,972.2 | 1.40× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 420.0 | 1.40× faster |
| Arguments: fromiter count | 512 Python integers | 10,800.1 | 7,680.1 | 1.41× faster |
| nvarray | 3 elements | 204.0 | 145.0 | 1.41× faster |
| Output reuse: remainder | 8 × 3, float64 | 830.1 | 590.0 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,605.1 | 1,140.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 779.8 | 553.3 | 1.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 32,000.0 | 22,700.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.5 | 1,200.0 | 1.42× faster |
| Array method: reshape | 3 elements | 262.9 | 185.3 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 1,050.0 | 1.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,296.7 | 14,981.2 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,400.0 | 5,200.0 | 1.42× faster |
| squeeze | 1 × 3 | 395.0 | 277.5 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,700.0 | 1,190.0 | 1.43× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,315.2 | 8,610.1 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 6,500.0 | 1.43× faster |
| zeros | 3 elements | 203.2 | 141.8 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| subtract | 1,024 elements | 766.1 | 528.3 | 1.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 402.3 | 276.7 | 1.45× faster |
| concatenate | 3 elements | 749.0 | 515.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.5 | 1,100.0 | 1.46× faster |
| integer subtract | 1,024 elements, int64 | 736.2 | 504.3 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 6,500.0 | 1.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| float64 | scalar 1,024 | 199.0 | 136.0 | 1.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 530.0 | 360.0 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,150.0 | 1.48× faster |
| flip | 3 elements | 644.0 | 435.5 | 1.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 4,700.0 | 1.49× faster |
| integer multiply | 1,024 elements, int64 | 787.0 | 527.5 | 1.49× faster |
| concatenate | 1,024 elements | 1,255.0 | 840.5 | 1.49× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,350.0 | 4,900.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,400.0 | 1,590.1 | 1.51× faster |
| integer abs | 1,024 elements, int64 | 700.1 | 462.5 | 1.51× faster |
| integer absolute | 1,024 elements, int64 | 706.6 | 466.4 | 1.52× faster |
| Array method: prod | 1,024 elements | 1,904.5 | 1,256.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 7,700.0 | 1.52× faster |
| empty | 1,024 elements | 242.5 | 159.5 | 1.52× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,525.0 | 2,970.0 | 1.52× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,940.1 | 7,830.1 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,750.0 | 4,400.0 | 1.53× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 495.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,501.0 | 14,000.0 | 1.54× faster |
| empty | 3 elements | 215.6 | 140.3 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 2,600.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,800.0 | 13,500.0 | 1.54× faster |
| zeros | 1,024 elements | 356.1 | 231.1 | 1.54× faster |
| random.seed | seed value | 1,630.5 | 1,056.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| iterable | 3 elements | 202.5 | 131.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 4,850.5 | 1.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 738.9 | 477.6 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 1,000.0 | 1.55× faster |
| integer operator.subtract | 1,024 elements, int64 | 770.2 | 496.7 | 1.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,745.0 | 1,770.0 | 1.55× faster |
| add | 1,024 elements | 835.6 | 537.4 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| multiply | 1,024 elements | 850.9 | 546.9 | 1.56× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 825.0 | 530.0 | 1.56× faster |
| unique | 1,024 elements | 12,442.1 | 7,989.5 | 1.56× faster |
| flip | 1,024 elements | 649.0 | 416.5 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,730.0 | 2,390.0 | 1.56× faster |
| tan | 1,024 elements | 8,603.5 | 5,511.3 | 1.56× faster |
| float64 | scalar 3 | 207.0 | 132.5 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| Array method: flatten | 3 elements | 292.7 | 186.2 | 1.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 13,900.5 | 1.58× faster |
| where(condition): 1d | 8 elements | 410.0 | 260.0 | 1.58× faster |
| atleast 1d | 3 elements | 399.0 | 253.0 | 1.58× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| square | 1,024 elements | 836.0 | 527.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 399.0 | 251.5 | 1.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,160.0 | 730.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 445.0 | 280.0 | 1.59× faster |
| hypot | 1,024 elements | 9,787.1 | 6,147.6 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,310.0 | 820.0 | 1.60× faster |
| rad2deg | 3 elements | 370.8 | 232.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 2,865.0 | 1,790.0 | 1.60× faster |
| Array method: astype | 1,024 elements | 901.8 | 563.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,650.0 | 13,500.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,100.0 | 5,050.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,510.1 | 940.0 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 57,735.7 | 35,755.4 | 1.61× faster |
| subtract | 3 elements | 396.4 | 245.4 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,600.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,220.0 | 755.0 | 1.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,000.5 | 13,600.0 | 1.62× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,400.1 | 865.0 | 1.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 940.0 | 580.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,001.0 | 3,700.0 | 1.62× faster |
| degrees | 3 elements | 374.0 | 230.5 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,600.5 | 13,901.0 | 1.63× faster |
| Array method: copy | 3 elements | 281.9 | 173.1 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,150.0 | 5,000.0 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| radians | 3 elements | 372.8 | 228.1 | 1.63× faster |
| deg2rad | 3 elements | 370.7 | 226.8 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,500.0 | 5,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.5 | 4,700.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| empty like | 3 elements | 389.0 | 235.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,600.0 | 1.65× faster |
| fabs | 3 elements | 489.0 | 295.5 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 863.0 | 521.0 | 1.66× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,080.0 | 650.0 | 1.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,130.0 | 680.0 | 1.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,735.7 | 39,530.4 | 1.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,465.0 | 2,080.0 | 1.67× faster |
| take | 1,024 elements | 2,579.0 | 1,547.5 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.0 | 660.0 | 1.67× faster |
| logical or | 1,024 elements | 1,734.5 | 1,035.7 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 3,700.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,800.0 | 13,600.0 | 1.68× faster |
| array | 3 elements | 387.0 | 230.8 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,500.0 | 1.68× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 1,100.0 | 1.68× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.1 | 440.0 | 1.68× faster |
| Output reuse: stack | 512 × 3, float64 | 8,605.1 | 5,095.1 | 1.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,900.0 | 13,500.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| add | 3 elements | 408.8 | 239.9 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.5 | 700.0 | 1.71× faster |
| ptp | 1,024 elements | 3,321.0 | 1,936.0 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,255.0 | 730.0 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,135.1 | 660.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,150.0 | 2,400.0 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,370.0 | 1,370.0 | 1.73× faster |
| sin out | 8 elements | 450.0 | 260.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| multiply | 3 elements | 396.9 | 228.9 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.5 | 2,500.0 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 302.5 | 173.5 | 1.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,970.0 | 2,275.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| Output reuse: invert | 512 × 3, int64 | 860.0 | 490.0 | 1.76× faster |
| nvarray | 1,024 elements | 342.0 | 194.7 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,900.0 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,285.2 | 6,985.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,220.1 | 690.0 | 1.77× faster |
| Output reuse: floor | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,850.5 | 5,000.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 350.0 | 1.77× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,730.0 | 1,540.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,370.3 | 18,245.2 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,650.0 | 12,200.0 | 1.77× faster |
| exp | 3 elements | 437.5 | 246.5 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,800.0 | 11,700.5 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 730.0 | 410.0 | 1.78× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,975.6 | 3,347.6 | 1.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| where(condition): 1d | 512 elements | 1,430.0 | 800.0 | 1.79× faster |
| size | 3 elements | 360.5 | 201.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,400.0 | 1.79× faster |
| logical xor | 3 elements | 436.1 | 242.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| where(condition): 2d | 512 × 2 | 4,950.1 | 2,750.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.5 | 500.0 | 1.80× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,300.0 | 720.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,110.1 | 6,685.0 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| atleast 2d | 3 elements | 676.5 | 372.5 | 1.82× faster |
| frombuffer.writable | 3 elements | 313.5 | 172.5 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,100.0 | 5,000.0 | 1.82× faster |
| var | 1,024 elements | 14,735.7 | 8,091.6 | 1.82× faster |
| divide | 3 elements | 397.6 | 218.1 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 675.0 | 370.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 950.0 | 520.0 | 1.83× faster |
| Output reuse: concatenate | 8 × 3, float64 | 860.0 | 470.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,600.0 | 11,800.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| expm1 | 3 elements | 480.5 | 262.0 | 1.83× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 66,395.7 | 36,100.4 | 1.84× faster |
| true divide | 3 elements | 388.7 | 211.2 | 1.84× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 67,190.7 | 36,435.4 | 1.84× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 429.9 | 232.4 | 1.85× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.0 | 400.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.5 | 1,000.0 | 1.85× faster |
| var | 3 elements | 12,297.6 | 6,638.6 | 1.85× faster |
| 2D vector subtraction | pre-existing rows | 427.2 | 230.2 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,650.5 | 12,200.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,800.0 | 1.86× faster |
| isscalar | 1,024 elements | 808.0 | 435.0 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 220.0 | 1.86× faster |
| integer add | 1,024 elements, int64 | 775.9 | 415.4 | 1.87× faster |
| arange | 1,024 elements | 753.6 | 402.5 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 812.3 | 433.1 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,648.3 | 877.7 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 432.8 | 230.2 | 1.88× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 810.3 | 430.8 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,900.5 | 9,500.0 | 1.88× faster |
| bincount | 3 elements | 483.5 | 256.5 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,000.5 | 11,650.5 | 1.89× faster |
| atleast 2d | 1,024 elements | 708.5 | 374.5 | 1.89× faster |
| log | 3 elements | 431.5 | 228.0 | 1.89× faster |
| arctan | 3 elements | 484.5 | 256.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 439.7 | 232.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,550.0 | 2,400.0 | 1.90× faster |
| arctan2 | 3 elements | 451.3 | 237.7 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,070.2 | 1,089.1 | 1.90× faster |
| fmin | 3 elements | 490.5 | 258.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,250.0 | 11,700.0 | 1.90× faster |
| sqrt out | 8 elements | 400.0 | 210.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 3,300.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 2,093.5 | 1,094.7 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 5,299.0 | 2,769.4 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,025.0 | 1,580.0 | 1.91× faster |
| Output reuse: take | 8 × 3, float64 | 1,800.0 | 940.0 | 1.91× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,300.0 | 1,200.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 418.1 | 218.1 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 2,084.6 | 1,085.8 | 1.92× faster |
| fromiter | 3 elements | 767.0 | 399.5 | 1.92× faster |
| log1p | 3 elements | 426.5 | 222.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,550.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| bitwise or | 1,024 elements | 787.8 | 408.6 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,350.0 | 700.0 | 1.93× faster |
| arccos | 3 elements | 381.3 | 197.5 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,600.0 | 9,100.0 | 1.93× faster |
| tan | 3 elements | 392.3 | 202.6 | 1.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 800.0 | 1.94× faster |
| matmul | 1,024 elements | 906.7 | 466.7 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,750.0 | 900.0 | 1.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,800.0 | 1.94× faster |
| log10 | 3 elements | 436.5 | 224.0 | 1.95× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,915.3 | 14,315.2 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 10,300.0 | 1.95× faster |
| Output reuse: positive | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: add | 8 × 3, float64 | 685.0 | 350.0 | 1.96× faster |
| Output reuse: multiply | 8 × 3, float64 | 685.0 | 350.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,950.0 | 11,200.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 421.1 | 214.0 | 1.97× faster |
| bitwise and | 1,024 elements | 821.7 | 416.9 | 1.97× faster |
| Array method: astype | 3 elements | 381.3 | 193.4 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,350.0 | 2,200.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 2,500.0 | 1.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,374.1 | 693.7 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.5 | 11,300.0 | 1.98× faster |
| ndim | 3 elements | 315.5 | 159.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,450.0 | 9,800.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 9,400.5 | 1.99× faster |
| ndim | 1,024 elements | 315.5 | 158.5 | 1.99× faster |
| rint | 3 elements | 456.0 | 229.0 | 1.99× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,320.0 | 1,165.0 | 1.99× faster |
| logical and | 3 elements | 419.9 | 210.7 | 1.99× faster |
| logical or | 3 elements | 447.4 | 224.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 600.0 | 300.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| right shift | 3 elements | 394.1 | 196.9 | 2.00× faster |
| normalize | 1,024 elements | 3,361.3 | 1,677.1 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,051.0 | 12,000.0 | 2.00× faster |
| log2 | 3 elements | 422.0 | 210.5 | 2.00× faster |
| sinh | 3 elements | 512.5 | 255.5 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 10,100.0 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,850.0 | 4,900.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,500.0 | 9,700.0 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 784.0 | 388.3 | 2.02× faster |
| integer subtract | 3 elements, int64 | 399.7 | 197.9 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,100.0 | 22,800.0 | 2.02× faster |
| arcsinh | 1,024 elements | 24,281.3 | 12,006.6 | 2.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,470.3 | 15,060.1 | 2.02× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,450.1 | 1,210.0 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 668.6 | 329.8 | 2.03× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| fmax | 3 elements | 518.0 | 255.0 | 2.03× faster |
| floor | 3 elements | 405.1 | 199.3 | 2.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,600.3 | 15,050.2 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 2,602.7 | 1,277.8 | 2.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,700.0 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 2,616.3 | 1,284.2 | 2.04× faster |
| Arguments: take clip | 8 × 3, float64 | 1,345.0 | 660.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,550.0 | 2.04× faster |
| frombuffer | 3 elements | 358.5 | 175.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,357.9 | 4,083.6 | 2.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 45,800.0 | 22,301.0 | 2.05× faster |
| sin | 3 elements | 383.7 | 186.8 | 2.05× faster |
| Output reuse: left shift | 8 × 3, int64 | 740.0 | 360.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,501.0 | 9,000.0 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 669.3 | 325.3 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 416.3 | 202.2 | 2.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,260.3 | 15,180.2 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 421.3 | 204.5 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| frombuffer | 1,024 elements | 360.0 | 174.5 | 2.06× faster |
| operator.divmod | 3 elements | 999.0 | 484.2 | 2.06× faster |
| integer pow | 3 elements, int64 | 400.5 | 193.9 | 2.07× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| bitwise or | 3 elements | 418.6 | 202.0 | 2.07× faster |
| operator.xor | 1,024 elements | 804.7 | 388.1 | 2.07× faster |
| integer power | 3 elements, int64 | 398.8 | 192.2 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,450.0 | 6,000.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,660.0 | 2,240.0 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 397.5 | 191.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: right shift | 8 × 3, int64 | 740.0 | 355.0 | 2.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,335.0 | 640.0 | 2.09× faster |
| Array method: flatten | 1,024 elements | 520.2 | 249.2 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,250.5 | 2.09× faster |
| ceil | 3 elements | 412.0 | 197.1 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,850.5 | 11,400.0 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,805.0 | 1,340.0 | 2.09× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 610.5 | 291.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| integer less equal | 3 elements, int64 | 372.9 | 177.4 | 2.10× faster |
| arcsin | 3 elements | 533.0 | 253.5 | 2.10× faster |
| logical not | 3 elements | 383.0 | 182.1 | 2.10× faster |
| bitwise xor | 1,024 elements | 806.2 | 383.3 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,500.5 | 2.11× faster |
| copysign | 3 elements | 533.0 | 252.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| isscalar | 3 elements | 824.5 | 390.0 | 2.11× faster |
| diagonal | 32 × 32 | 997.5 | 471.5 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,300.0 | 11,000.0 | 2.12× faster |
| cos | 3 elements | 390.9 | 184.5 | 2.12× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 890.0 | 420.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Array method: copy | 1,024 elements | 511.3 | 240.5 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,400.5 | 11,000.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 7,724.0 | 3,630.1 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,300.0 | 2.13× faster |
| dot | 1,024 elements | 748.1 | 351.0 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| diagonal | 1 × 3 | 1,013.5 | 474.5 | 2.14× faster |
| maximum | 3 elements | 426.3 | 199.2 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,100.0 | 2.14× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 600.0 | 280.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.5 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.5 | 700.0 | 2.14× faster |
| arcsinh | 3 elements | 885.5 | 411.5 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| invert | 1,024 elements | 661.5 | 306.9 | 2.16× faster |
| equal | 3 elements | 417.8 | 193.8 | 2.16× faster |
| negative | 1,024 elements | 651.1 | 302.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,900.0 | 3,200.0 | 2.16× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,698.1 | 1,250.7 | 2.16× faster |
| hypot | 3 elements | 424.6 | 196.8 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| minimum | 3 elements | 431.2 | 199.6 | 2.16× faster |
| arange | 3 elements | 473.2 | 219.0 | 2.16× faster |
| integer remainder | 3 elements, int64 | 423.5 | 195.9 | 2.16× faster |
| fmin.different | 3 elements | 421.0 | 194.5 | 2.16× faster |
| integer mod | 3 elements, int64 | 423.6 | 195.6 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| greater | 3 elements | 417.4 | 192.5 | 2.17× faster |
| left shift | 3 elements | 410.5 | 189.1 | 2.17× faster |
| Output reuse: vecdot | 8 × 3, float64 | 890.1 | 410.0 | 2.17× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,310.1 | 2,440.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| interp.periodic | 1,024 elements | 37,436.9 | 17,175.7 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 3,300.0 | 2.18× faster |
| column stack | 1,024 elements | 3,442.5 | 1,577.0 | 2.18× faster |
| less | 3 elements | 416.0 | 190.2 | 2.19× faster |
| integer divmod | 3 elements, int64 | 994.5 | 453.7 | 2.19× faster |
| bitwise not | 3 elements | 372.2 | 169.8 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 429.2 | 195.8 | 2.19× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,950.5 | 1,800.0 | 2.19× faster |
| reshape | 1,024 elements | 1,270.0 | 578.0 | 2.20× faster |
| bitwise invert | 1,024 elements | 666.5 | 303.3 | 2.20× faster |
| not equal | 3 elements | 412.7 | 187.8 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| bitwise and | 3 elements | 418.3 | 189.7 | 2.21× faster |
| invert | 3 elements | 376.2 | 170.4 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| signbit | 3 elements | 499.5 | 226.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| isinf | 3 elements | 499.0 | 225.5 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,450.5 | 11,500.0 | 2.21× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,400.5 | 9,650.5 | 2.22× faster |
| repeat | 1,024 elements | 3,259.0 | 1,468.5 | 2.22× faster |
| integer less | 3 elements, int64 | 419.5 | 188.9 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 450.0 | 2.22× faster |
| isfinite | 3 elements | 514.5 | 231.5 | 2.22× faster |
| sign | 3 elements | 384.4 | 172.9 | 2.22× faster |
| abs | 1,024 elements | 713.8 | 320.9 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,800.5 | 9,800.5 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.5 | 2,200.0 | 2.23× faster |
| integer multiply | 3 elements, int64 | 413.9 | 185.7 | 2.23× faster |
| integer maximum | 3 elements, int64 | 414.9 | 186.0 | 2.23× faster |
| copy | 3 elements | 1,300.0 | 582.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,900.0 | 9,800.0 | 2.23× faster |
| bitwise invert | 3 elements | 378.3 | 168.8 | 2.24× faster |
| integer equal | 3 elements, int64 | 421.1 | 187.5 | 2.25× faster |
| positive | 3 elements | 378.3 | 168.3 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,900.0 | 8,400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.5 | 1,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 8,700.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,701.0 | 11,400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,550.5 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| bitwise not | 1,024 elements | 685.0 | 302.6 | 2.26× faster |
| integer positive | 3 elements, int64 | 370.8 | 163.8 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,200.0 | 2.27× faster |
| integer greater | 3 elements, int64 | 415.7 | 182.9 | 2.27× faster |
| integer add | 3 elements, int64 | 413.7 | 181.9 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| integer greater equal | 3 elements, int64 | 419.2 | 184.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,900.0 | 2,150.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,100.0 | 11,001.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,001.0 | 8,750.5 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.5 | 8,300.0 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 474.5 | 206.9 | 2.29× faster |
| clip | 1,024 elements | 3,224.6 | 1,405.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 430.1 | 187.2 | 2.30× faster |
| integer negative | 3 elements, int64 | 392.8 | 170.8 | 2.30× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| empty like | 1,024 elements | 464.0 | 201.5 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,351.0 | 11,000.0 | 2.30× faster |
| less equal | 3 elements | 443.3 | 191.8 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,550.5 | 2,400.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,200.0 | 2.32× faster |
| sqrt | 3 elements | 369.0 | 159.0 | 2.32× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,100.0 | 2.32× faster |
| greater equal | 3 elements | 445.5 | 191.6 | 2.33× faster |
| integer operator.add | 3 elements, int64 | 428.8 | 184.4 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 682.9 | 293.6 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,900.5 | 9,400.5 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,750.0 | 1,175.0 | 2.34× faster |
| squared distance | 1,024 elements | 1,804.6 | 770.6 | 2.34× faster |
| Array method: tobytes | 1,024 elements | 621.0 | 264.6 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,300.0 | 2.35× faster |
| amax | 1,024 elements | 1,969.2 | 838.3 | 2.35× faster |
| integer minimum | 3 elements, int64 | 417.0 | 177.4 | 2.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,800.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,250.0 | 1,800.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,100.0 | 4,700.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,200.0 | 2.36× faster |
| bitwise xor | 3 elements | 443.0 | 187.4 | 2.36× faster |
| inner | 1,024 elements | 1,004.0 | 424.5 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 449.5 | 189.7 | 2.37× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,590.0 | 670.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 361.2 | 151.6 | 2.38× faster |
| squared length | 1,024 elements | 830.4 | 347.7 | 2.39× faster |
| 3D vector absolute value | pre-existing rows | 357.6 | 149.7 | 2.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| operator.floordiv | 3 elements | 466.2 | 194.8 | 2.39× faster |
| operator.right shift | 3 elements | 467.7 | 195.3 | 2.39× faster |
| amin | 1,024 elements | 1,986.5 | 828.4 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| integer absolute | 3 elements, int64 | 392.2 | 163.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 3,200.0 | 2.41× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,035.0 | 430.0 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,200.0 | 2.41× faster |
| abs | 3 elements | 385.3 | 159.9 | 2.41× faster |
| absolute | 3 elements | 382.9 | 158.9 | 2.41× faster |
| 3D vector unary plus | pre-existing rows | 378.5 | 156.3 | 2.42× faster |
| isnan | 3 elements | 545.0 | 225.0 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 491.5 | 202.4 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| copy | 1,024 elements | 1,796.0 | 739.5 | 2.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 691.9 | 284.6 | 2.43× faster |
| absolute | 1,024 elements | 719.1 | 295.1 | 2.44× faster |
| Output reuse: take | 512 × 3, float64 | 3,875.1 | 1,590.0 | 2.44× faster |
| result type | 3 elements | 264.5 | 108.5 | 2.44× faster |
| result type | 1,024 elements | 263.2 | 107.9 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 476.5 | 195.1 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 660.0 | 270.0 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 458.0 | 187.3 | 2.45× faster |
| operator.left shift | 3 elements | 472.9 | 193.2 | 2.45× faster |
| divmod | 3 elements | 996.7 | 406.8 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.0 | 350.0 | 2.46× faster |
| Array method: all | 1,024 elements | 1,717.3 | 697.8 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| unravel index | 3 elements | 954.0 | 387.5 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.5 | 1,500.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,650.0 | 3,100.0 | 2.47× faster |
| in-place mod | 1,024 elements | 8,400.0 | 3,400.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 380.0 | 153.5 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 2,100.0 | 2.48× faster |
| integer abs | 3 elements, int64 | 401.4 | 162.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| array equiv | 1,024 elements | 2,616.5 | 1,052.0 | 2.49× faster |
| integer operator.less | 3 elements, int64 | 461.9 | 185.2 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 472.7 | 189.1 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| broadcast shapes | 1,024 elements | 2,102.5 | 841.0 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 458.3 | 183.3 | 2.50× faster |
| shape | 3 elements | 331.0 | 131.5 | 2.52× faster |
| cumprod | 1,024 elements | 5,604.3 | 2,221.5 | 2.52× faster |
| shape | 1,024 elements | 331.0 | 131.0 | 2.53× faster |
| copysign | 1,024 elements | 1,329.0 | 525.5 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| operator.xor | 3 elements | 489.7 | 193.6 | 2.53× faster |
| integer operator.greater equal | 3 elements, int64 | 466.5 | 184.4 | 2.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,810.0 | 1,110.1 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| isneginf | 1,024 elements | 2,242.0 | 885.0 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 466.8 | 184.2 | 2.53× faster |
| operator.matmul | 1,024 elements | 1,016.5 | 401.0 | 2.53× faster |
| integer operator.multiply | 3 elements, int64 | 455.0 | 179.4 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,300.0 | 4,450.0 | 2.54× faster |
| integer operator.less equal | 3 elements, int64 | 466.0 | 183.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.1 | 270.0 | 2.56× faster |
| bool | scalar 3 | 300.5 | 117.5 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,301.0 | 4,800.0 | 2.56× faster |
| random.randint | 1,024 elements | 13,835.7 | 5,387.1 | 2.57× faster |
| nonzero | 3 elements | 815.0 | 317.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| diag | 3 elements | 1,651.5 | 641.5 | 2.57× faster |
| broadcast arrays | 3 elements | 1,715.5 | 666.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,050.5 | 3,900.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| prod | 1,024 elements | 3,280.0 | 1,269.5 | 2.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,920.1 | 1,130.0 | 2.58× faster |
| nonzero | 1,024 elements | 3,934.5 | 1,521.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,500.0 | 2,900.0 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,190.1 | 2,390.0 | 2.59× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 270.0 | 2.59× faster |
| where | 1,024 elements | 1,857.1 | 714.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,300.0 | 500.0 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 9,490.0 | 3,649.2 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,400.0 | 2.61× faster |
| random.rand | 3 elements | 713.0 | 273.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 650.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,300.5 | 4,700.0 | 2.62× faster |
| integer mod | 1,024 elements, int64 | 7,958.3 | 3,038.9 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| Array method: prod | 3 elements | 748.0 | 285.5 | 2.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,830.0 | 1,080.0 | 2.62× faster |
| nanmax | 1,024 elements, finite/NaN | 3,627.5 | 1,383.0 | 2.62× faster |
| integer remainder | 1,024 elements, int64 | 8,014.6 | 3,045.9 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,701.0 | 7,100.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,450.0 | 3,200.0 | 2.64× faster |
| negative | 3 elements | 423.5 | 160.3 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,035.7 | 3,034.4 | 2.65× faster |
| operator.divmod | 1,024 elements | 9,540.5 | 3,600.8 | 2.65× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,830.0 | 690.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 7,100.0 | 2.65× faster |
| split | 1,024 elements | 11,888.6 | 4,476.6 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,500.0 | 2.67× faster |
| array split | 1,024 elements | 11,447.1 | 4,292.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,551.0 | 9,200.0 | 2.67× faster |
| round.decimals | 3 elements | 3,264.0 | 1,222.5 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 432.7 | 162.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 2,150.0 | 2.67× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| Array method: max | 3 elements | 633.5 | 236.4 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,400.0 | 3,500.0 | 2.69× faster |
| Output reuse: stack | 8 × 3, float64 | 2,740.0 | 1,020.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.5 | 1,600.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 7,400.0 | 2,750.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,100.0 | 6,700.0 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 459.8 | 170.2 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,601.0 | 9,100.0 | 2.70× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 433.7 | 160.3 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,700.0 | 8,700.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: round | 8 × 3, float64 | 1,315.0 | 480.0 | 2.74× faster |
| vstack | 1,024 elements | 3,343.0 | 1,220.0 | 2.74× faster |
| integer operator.negative | 3 elements, int64 | 452.8 | 165.2 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,750.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,150.0 | 2.74× faster |
| column stack | 3 elements | 2,272.0 | 826.5 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| diag | 32 elements | 1,900.0 | 688.5 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,350.0 | 2,300.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 1,900.0 | 2.76× faster |
| Arguments: interp period | 512 elements | 18,145.2 | 6,565.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,150.0 | 1,500.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D vector negation | pre-existing rows | 406.6 | 146.7 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| bool | scalar 1,024 | 329.5 | 118.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,300.5 | 8,700.0 | 2.79× faster |
| 3D vector negation | pre-existing rows | 413.5 | 147.9 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Array method: sum | 1,024 elements | 937.4 | 334.5 | 2.80× faster |
| transpose | 16 × 64 | 575.0 | 205.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,300.0 | 2.81× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,010.1 | 715.1 | 2.81× faster |
| nanmin | 1,024 elements, finite/NaN | 3,763.0 | 1,338.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.5 | 2,400.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.5 | 600.0 | 2.83× faster |
| Array method: min | 3 elements | 640.6 | 225.6 | 2.84× faster |
| array split | 3 elements | 9,762.6 | 3,433.0 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.5 | 1,300.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 2,300.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,200.5 | 9,200.0 | 2.85× faster |
| transpose | 1 × 3 | 576.0 | 202.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,850.5 | 2,400.0 | 2.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,030.0 | 710.0 | 2.86× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,050.0 | 1,065.0 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.5 | 1,500.0 | 2.87× faster |
| integer positive | 1,024 elements, int64 | 676.3 | 235.7 | 2.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,850.0 | 1,340.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.5 | 1,300.0 | 2.88× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,330.0 | 1,500.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,600.0 | 9,200.0 | 2.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 790.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.5 | 1,500.0 | 2.90× faster |
| flatnonzero | 1,024 elements | 4,680.1 | 1,612.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| vstack | 3 elements | 2,555.5 | 877.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,800.0 | 2.92× faster |
| eye | 2 × 2 | 1,499.5 | 513.5 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| around.decimals | 3 elements | 3,241.0 | 1,105.5 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 675.0 | 230.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| count nonzero | 3 elements | 435.5 | 147.0 | 2.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,350.0 | 790.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 480.5 | 161.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,200.5 | 8,800.0 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,145.0 | 720.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,050.5 | 8,700.0 | 2.99× faster |
| array equal | 1,024 elements | 2,501.0 | 835.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 700.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 1,050.0 | 350.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.5 | 550.0 | 3.00× faster |
| interp.unordered | 3 elements | 996.5 | 331.0 | 3.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,505.2 | 5,805.1 | 3.02× faster |
| split | 3 elements | 10,793.1 | 3,572.5 | 3.02× faster |
| stack | 1,024 elements | 3,296.8 | 1,089.1 | 3.03× faster |
| integer divide | 3 elements, int64 | 943.8 | 311.6 | 3.03× faster |
| operator.floordiv | 1,024 elements | 7,953.6 | 2,625.2 | 3.03× faster |
| integer true divide | 3 elements, int64 | 946.3 | 312.3 | 3.03× faster |
| isposinf | 1,024 elements | 2,741.0 | 903.0 | 3.04× faster |
| integer operator.true divide | 3 elements, int64 | 984.1 | 324.1 | 3.04× faster |
| integer floor divide | 1,024 elements, int64 | 8,121.6 | 2,672.5 | 3.04× faster |
| eye | 32 × 32 | 1,888.5 | 619.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| interp | 3 elements | 981.0 | 320.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,500.0 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 4,300.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,550.5 | 1,800.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| int64 | scalar 3 | 349.5 | 112.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 2,410.0 | 770.0 | 3.13× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,150.5 | 4,200.0 | 3.13× faster |
| rad2deg | 1,024 elements | 1,831.0 | 584.2 | 3.13× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,830.1 | 1,540.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,350.0 | 1,700.0 | 3.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.5 | 600.0 | 3.17× faster |
| integer operator.positive | 1,024 elements, int64 | 716.0 | 225.6 | 3.17× faster |
| degrees | 1,024 elements | 1,855.9 | 584.0 | 3.18× faster |
| int64 | scalar 1,024 | 357.5 | 112.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,300.0 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,150.5 | 1,300.0 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,380.0 | 430.0 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.5 | 1,800.0 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,550.5 | 1,400.0 | 3.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,950.5 | 6,750.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,350.0 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| intp | scalar 3 | 367.0 | 112.0 | 3.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,995.1 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| Arguments: index range | 512 × 3, float64 | 28,545.3 | 8,535.1 | 3.34× faster |
| Array protocol: iter | 3 int64 elements | 774.5 | 231.5 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,700.0 | 1,700.0 | 3.35× faster |
| fliplr | 3 elements | 528.5 | 157.5 | 3.36× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,359.0 | 10,821.1 | 3.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,000.0 | 8,000.5 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,650.0 | 3.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| fliplr | 1,024 elements | 525.5 | 154.0 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| stack | 3 elements | 2,490.0 | 727.7 | 3.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| intp | scalar 1,024 | 384.0 | 112.0 | 3.43× faster |
| distance | 1,024 elements | 2,867.7 | 835.6 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 520.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,635.0 | 1,050.0 | 3.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,680.1 | 2,505.0 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,550.1 | 1,020.0 | 3.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,350.0 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,880.0 | 540.0 | 3.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,300.0 | 8,100.0 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,750.0 | 500.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.5 | 1,400.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.5 | 1,300.0 | 3.50× faster |
| searchsorted | 1,024 elements | 15,212.2 | 4,327.5 | 3.52× faster |
| Array method: any | 3 elements | 1,398.0 | 397.0 | 3.52× faster |
| count nonzero | 1,024 elements | 1,016.0 | 288.0 | 3.53× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| Array protocol: iter | 1,024 int64 elements | 37,674.9 | 10,655.6 | 3.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,315.1 | 1,220.1 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,250.0 | 1,200.0 | 3.54× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,630.1 | 1,010.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.5 | 1,000.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,700.0 | 3.62× faster |
| in-place bitwise xor | 1,024 elements | 1,450.0 | 400.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 3,800.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,800.0 | 3.63× faster |
| Output reuse: radians | 512 × 3, float64 | 2,325.0 | 640.0 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,450.1 | 670.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,260.0 | 1,160.0 | 3.67× faster |
| array equiv | 3 elements | 2,101.5 | 572.0 | 3.67× faster |
| matmul | 3 elements | 802.4 | 216.9 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,400.0 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 970.0 | 260.0 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 742.8 | 198.8 | 3.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,590.1 | 2,030.1 | 3.74× faster |
| outer | 1,024 elements | 11,234.6 | 2,996.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,500.0 | 3.77× faster |
| flatnonzero | 3 elements | 1,530.0 | 404.0 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,715.1 | 2,820.1 | 3.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,700.0 | 3.81× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,100.5 | 3,700.0 | 3.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,750.0 | 3.81× faster |
| array equal | 3 elements | 1,861.0 | 487.5 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,260.0 | 330.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,500.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,200.0 | 2,400.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| where | 3 elements | 854.3 | 222.6 | 3.84× faster |
| Array method: sum | 3 elements | 624.6 | 162.5 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,200.0 | 3.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,200.0 | 1,350.5 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,400.0 | 3.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,400.0 | 3.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,595.1 | 930.0 | 3.87× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,565.0 | 920.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,750.5 | 3,800.0 | 3.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,200.0 | 3,400.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,400.0 | 3.88× faster |
| trace | 32 × 32 | 1,715.5 | 441.5 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| integer operator.matmul | 3 elements, int64 | 822.2 | 211.1 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,200.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,200.0 | 3.91× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| frombuffer.offset | 1,024 elements | 693.0 | 177.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| positive | 1,024 elements | 901.2 | 230.0 | 3.92× faster |
| cumsum | 1,024 elements | 5,118.1 | 1,306.0 | 3.92× faster |
| ravel multi index | 3 elements | 1,115.0 | 284.5 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 933.2 | 238.1 | 3.92× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,685.0 | 940.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,300.0 | 3.92× faster |
| diff | 1,024 elements | 4,241.5 | 1,081.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 934.2 | 237.4 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 3,200.0 | 3.94× faster |
| full | 1,024 elements | 1,317.0 | 334.0 | 3.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,200.0 | 3,600.0 | 3.94× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,450.5 | 3,400.0 | 3.96× faster |
| Output reuse: sum | 512 × 3, float64 | 9,140.1 | 2,310.0 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 942.7 | 238.2 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 953.5 | 240.5 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 747.6 | 188.5 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,100.0 | 3.97× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,270.1 | 320.0 | 3.97× faster |
| broadcast to | 3 elements | 4,004.5 | 1,008.5 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.0 | 3,700.0 | 3.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,310.0 | 1,080.0 | 3.99× faster |
| 2D vector subtraction | existing row, tuple as left operand | 767.2 | 191.8 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 3,700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 956.6 | 238.0 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 772.0 | 192.0 | 4.02× faster |
| 2D vector addition | indexed row, tuple as left operand | 958.3 | 238.0 | 4.03× faster |
| frombuffer.offset | 3 elements | 711.0 | 176.5 | 4.03× faster |
| identity | 2 × 2 | 2,220.0 | 550.5 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 963.9 | 238.7 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 762.3 | 188.6 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 941.9 | 232.8 | 4.05× faster |
| 3D vector addition | indexed row, tuple as right operand | 971.7 | 239.8 | 4.05× faster |
| 2D vector addition | existing row, tuple as left operand | 773.1 | 190.5 | 4.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,800.0 | 3,400.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,800.5 | 2,900.0 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 787.1 | 193.3 | 4.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,540.1 | 2,580.1 | 4.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,340.1 | 1,060.0 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 965.0 | 235.6 | 4.10× faster |
| Arguments: searchsorted right | 512 elements | 1,270.0 | 310.0 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.5 | 3,100.0 | 4.10× faster |
| rollaxis | 1 × 3 | 950.5 | 232.0 | 4.10× faster |
| rollaxis | 16 × 64 | 942.5 | 229.5 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 767.9 | 186.7 | 4.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| identity | 32 × 32 | 2,688.0 | 650.5 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,325.1 | 320.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.5 | 1,400.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,100.5 | 3,400.0 | 4.15× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,370.1 | 330.0 | 4.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,250.0 | 4.16× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 777.8 | 186.9 | 4.16× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,080.0 | 980.0 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,250.0 | 300.0 | 4.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.5 | 1,200.0 | 4.17× faster |
| broadcast arrays | 1,024 elements | 2,053.5 | 492.5 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 988.0 | 236.8 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 789.8 | 189.1 | 4.18× faster |
| ix  | 1,024 elements | 3,128.6 | 748.5 | 4.18× faster |
| 3D vector addition | indexed row, tuple as left operand | 992.3 | 237.3 | 4.18× faster |
| 3D vector addition | existing row, tuple as left operand | 803.7 | 191.8 | 4.19× faster |
| 3D vector addition | existing row, tuple as right operand | 796.3 | 190.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 3,400.0 | 4.21× faster |
| moveaxis | 16 × 64 | 4,061.5 | 964.0 | 4.21× faster |
| moveaxis | 1 × 3 | 4,065.5 | 961.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.5 | 1,300.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.5 | 3,400.0 | 4.24× faster |
| vecdot | 3 elements | 735.0 | 173.0 | 4.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,700.3 | 6,990.0 | 4.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 999.1 | 234.7 | 4.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,035.5 | 243.2 | 4.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 760.7 | 177.8 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| trace | 1 × 3 | 1,790.5 | 415.5 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| linspace: dtype=int64 | 512 samples | 8,020.1 | 1,840.0 | 4.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,052.5 | 241.3 | 4.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,950.0 | 4,800.0 | 4.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,040.1 | 2,070.0 | 4.37× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,077.3 | 246.4 | 4.37× faster |
| ix  | 3 elements | 3,135.6 | 716.9 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| in-place left shift | 3 elements | 1,100.0 | 250.5 | 4.39× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,725.2 | 2,440.0 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 782.7 | 177.6 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,700.0 | 4.41× faster |
| full like | 1,024 elements | 1,614.5 | 365.5 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 756.4 | 171.1 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 650.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,220.0 | 720.0 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| interp.unordered | 1,024 elements | 61,727.2 | 13,680.2 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 783.0 | 173.2 | 4.52× faster |
| all | 1,024 elements | 2,854.9 | 631.1 | 4.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,035.0 | 890.0 | 4.53× faster |
| hstack | 1,024 elements | 2,450.8 | 539.8 | 4.54× faster |
| indices | 32 × 32 | 3,743.5 | 824.5 | 4.54× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| full | 3 elements | 914.0 | 199.5 | 4.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,300.0 | 1,375.1 | 4.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Array method: any | 1,024 elements | 1,829.5 | 396.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,950.0 | 2,800.0 | 4.62× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,385.0 | 730.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,900.0 | 1,700.0 | 4.65× faster |
| unique: return index | 512 elements | 14,295.1 | 3,070.0 | 4.66× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.5 | 4.66× faster |
| take | 3 elements | 1,319.0 | 283.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 750.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.5 | 750.0 | 4.67× faster |
| broadcast shapes | 3 elements | 1,824.0 | 390.5 | 4.67× faster |
| unique: return counts | 512 elements | 14,360.2 | 3,070.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 29,425.3 | 6,285.0 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| fabs | 1,024 elements | 2,062.0 | 438.5 | 4.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,100.0 | 5,550.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| Arguments: searchsorted right | 8 elements | 1,280.1 | 270.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.5 | 1,400.0 | 4.75× faster |
| ones | 1,024 elements | 1,368.6 | 287.8 | 4.76× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,380.0 | 500.0 | 4.76× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,780.1 | 2,050.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,735.0 | 570.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 250.0 | 4.80× faster |
| Output reuse: std | 512 × 3, float64 | 30,725.3 | 6,400.1 | 4.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,035.1 | 840.0 | 4.80× faster |
| 2D vector cross product | pre-existing rows | 508.0 | 105.7 | 4.81× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,220.1 | 670.0 | 4.81× faster |
| Arguments: unique equal nan | 512 elements | 13,625.1 | 2,825.1 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,200.0 | 1,700.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.5 | 1,300.0 | 4.85× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,570.1 | 530.0 | 4.85× faster |
| radians | 1,024 elements | 1,870.1 | 385.1 | 4.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,400.0 | 700.0 | 4.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,985.1 | 820.1 | 4.86× faster |
| expand dims | 3 elements | 2,293.0 | 471.0 | 4.87× faster |
| array | 1,024 elements | 29,151.3 | 5,983.1 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| full like | 3 elements | 1,209.0 | 248.0 | 4.88× faster |
| deg2rad | 1,024 elements | 1,856.4 | 379.8 | 4.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| diff | 3 elements | 3,251.0 | 663.0 | 4.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| zeros like: dtype=bool | 8 elements | 1,190.0 | 240.0 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,350.0 | 4.96× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,560.3 | 6,350.0 | 4.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,685.0 | 740.0 | 4.98× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,490.0 | 500.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,250.1 | 450.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.5 | 1,300.0 | 5.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,610.1 | 720.0 | 5.01× faster |
| Arguments: index range | 8 × 3, float64 | 3,120.0 | 620.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,350.0 | 5.04× faster |
| expand dims | 1,024 elements | 2,386.0 | 473.5 | 5.04× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,995.4 | 6,340.1 | 5.05× faster |
| Arguments: std correction | 512 × 3, float64 | 31,110.4 | 6,155.1 | 5.05× faster |
| repeat | 3 elements | 1,333.0 | 263.5 | 5.06× faster |
| Arguments: var correction | 512 × 3, float64 | 30,095.3 | 5,945.1 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,100.0 | 1,600.0 | 5.06× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,915.1 | 2,945.0 | 5.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.5 | 1,300.0 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,690.0 | 725.0 | 5.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,500.3 | 5,990.1 | 5.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,525.0 | 690.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| cross | 1,024 × 3 | 29,881.3 | 5,839.8 | 5.12× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,100.5 | 5,100.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,150.0 | 5.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 750.0 | 5.13× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 290.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,160.1 | 420.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.5 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.5 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,050.1 | 1,750.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 550.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,300.0 | 1,600.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.5 | 1,000.0 | 5.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,600.0 | 690.1 | 5.22× faster |
| zeros like: dtype=int | 8 elements | 1,200.0 | 230.0 | 5.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,070.0 | 780.0 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,280.4 | 5,775.0 | 5.24× faster |
| operator.matmul | 3 elements | 879.5 | 167.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| zeros like: dtype=float | 8 elements | 1,160.0 | 220.0 | 5.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 550.0 | 5.27× faster |
| Output reuse: mean | 512 × 3, float64 | 12,475.1 | 2,365.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.5 | 1,000.0 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 750.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| linalg.det | 32 × 32 | 10,494.4 | 1,957.4 | 5.36× faster |
| ones like | 1,024 elements | 1,942.5 | 361.0 | 5.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,100.0 | 1,500.0 | 5.40× faster |
| broadcast to | 1,024 elements | 3,709.5 | 686.0 | 5.41× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,800.0 | 4,400.0 | 5.41× faster |
| Array method: all | 3 elements | 1,251.9 | 230.8 | 5.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.5 | 700.5 | 5.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| zeros like: dtype=bool | 512 elements | 1,310.0 | 240.0 | 5.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| determinant | 32 × 32 | 11,009.1 | 1,990.3 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,340.0 | 420.0 | 5.57× faster |
| outer | 3 elements | 2,016.5 | 361.5 | 5.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,130.1 | 1,450.0 | 5.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,405.1 | 1,320.1 | 5.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| Array method: mean | 1,024 elements | 3,286.5 | 570.0 | 5.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,050.0 | 700.0 | 5.79× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,405.1 | 1,450.0 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,700.5 | 1,500.0 | 5.80× faster |
| inner | 3 elements | 948.5 | 163.5 | 5.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,960.0 | 850.0 | 5.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,200.0 | 5.92× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 250.0 | 5.92× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,840.1 | 1,320.1 | 5.94× faster |
| 2D vector dot product | pre-existing rows | 609.0 | 102.4 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,000.0 | 5.95× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 250.0 | 5.96× faster |
| ravel multi index | 1,024 elements | 5,330.6 | 890.0 | 5.99× faster |
| dot | 3 elements | 639.9 | 106.8 | 5.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 200.0 | 6.00× faster |
| 3D vector dot product | pre-existing rows | 612.8 | 102.1 | 6.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,720.4 | 5,930.0 | 6.02× faster |
| meshgrid | two 32-element vectors | 17,271.7 | 2,867.0 | 6.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,250.0 | 1,200.0 | 6.04× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 61,260.6 | 10,135.1 | 6.04× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,325.2 | 2,360.0 | 6.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,525.0 | 580.0 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 65,910.7 | 10,835.2 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| linspace: dtype=float64 | 512 samples | 6,605.1 | 1,080.0 | 6.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| random.uniform | 3 elements | 2,006.5 | 324.5 | 6.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 66,355.7 | 10,730.1 | 6.18× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,530.1 | 1,050.1 | 6.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,750.0 | 600.0 | 6.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,820.0 | 290.0 | 6.28× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 3,600.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 700.0 | 6.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,585.1 | 570.0 | 6.29× faster |
| around | 3 elements | 1,364.5 | 216.5 | 6.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,120.7 | 10,640.1 | 6.31× faster |
| sum | 1,024 elements | 2,194.7 | 346.7 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,840.0 | 760.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,870.0 | 290.0 | 6.45× faster |
| ptp | 3 elements | 2,664.0 | 413.0 | 6.45× faster |
| sort | 3 elements, non-monotonic | 2,154.0 | 331.0 | 6.51× faster |
| argwhere | 1,024 elements | 6,368.2 | 976.2 | 6.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 700.0 | 6.57× faster |
| std | 1,024 elements | 15,655.7 | 2,378.0 | 6.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,950.5 | 600.0 | 6.58× faster |
| Array protocol: contains | 1,024 int64 elements | 2,407.4 | 365.2 | 6.59× faster |
| hstack | 3 elements | 1,702.4 | 257.7 | 6.61× faster |
| ones | 3 elements | 970.1 | 145.8 | 6.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 700.0 | 6.71× faster |
| argsort | 3 elements, non-monotonic | 1,641.0 | 243.5 | 6.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,450.0 | 1,400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 600.0 | 6.75× faster |
| 2D vector squared length | pre-existing rows | 684.3 | 100.2 | 6.83× faster |
| squared length | 3 elements | 720.1 | 105.2 | 6.85× faster |
| ones like | 3 elements | 1,488.0 | 217.0 | 6.86× faster |
| Output reuse: amax | 512 × 3, float64 | 18,320.2 | 2,670.0 | 6.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| Output reuse: amin | 512 × 3, float64 | 18,335.2 | 2,640.0 | 6.95× faster |
| 3D vector squared length | pre-existing rows | 696.4 | 100.1 | 6.96× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,930.0 | 420.0 | 6.98× faster |
| Output reuse: prod | 512 × 3, float64 | 8,790.1 | 1,260.0 | 6.98× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,480.2 | 2,790.1 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,985.0 | 710.1 | 7.02× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,620.0 | 230.0 | 7.04× faster |
| Array method: mean | 3 elements | 2,884.5 | 409.5 | 7.04× faster |
| linspace: dtype=bool | 512 samples | 7,190.1 | 1,020.0 | 7.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,085.0 | 720.0 | 7.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,910.0 | 270.0 | 7.07× faster |
| argmax | 3 elements | 1,566.5 | 221.0 | 7.09× faster |
| Arguments: interp period | 8 elements | 11,245.1 | 1,585.0 | 7.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,130.7 | 7,910.1 | 7.10× faster |
| argmin | 3 elements | 1,575.0 | 221.5 | 7.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,780.0 | 250.1 | 7.12× faster |
| meshgrid | two 3-element vectors | 15,277.7 | 2,130.0 | 7.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,275.1 | 1,010.0 | 7.20× faster |
| diagflat | 32 elements | 5,659.1 | 785.5 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,025.2 | 2,755.0 | 7.27× faster |
| Output reuse: sum | 8 × 3, float64 | 2,350.0 | 320.0 | 7.34× faster |
| nansum | 1,024 elements, finite/NaN | 9,651.6 | 1,310.0 | 7.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,000.5 | 1,900.0 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,345.0 | 720.0 | 7.42× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,450.0 | 330.0 | 7.42× faster |
| Output reuse: prod | 8 × 3, float64 | 2,240.0 | 300.0 | 7.47× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,885.1 | 920.0 | 7.48× faster |
| zeros like | 1,024 elements | 1,517.3 | 202.6 | 7.49× faster |
| searchsorted | 3 elements | 1,384.0 | 183.5 | 7.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 500.0 | 7.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,815.3 | 3,515.1 | 7.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| interp.periodic | 3 elements | 10,638.1 | 1,360.5 | 7.82× faster |
| isneginf | 3 elements | 1,767.5 | 224.5 | 7.87× faster |
| reshape | 3 elements | 2,512.0 | 318.0 | 7.90× faster |
| zeros like | 3 elements | 1,222.1 | 154.7 | 7.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 1,300.0 | 7.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,655.1 | 710.0 | 7.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,560.0 | 320.0 | 8.00× faster |
| round | 3 elements | 1,364.2 | 169.8 | 8.03× faster |
| linspace: endpoint=False | 512 samples | 5,465.1 | 675.0 | 8.10× faster |
| Array protocol: repr | 1,024 int64 elements | 46,885.5 | 5,789.1 | 8.10× faster |
| Output reuse: amin | 8 × 3, float64 | 2,620.0 | 320.1 | 8.18× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,910.0 | 230.0 | 8.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,210.6 | 7,050.1 | 8.40× faster |
| indices | 2 × 2 | 2,772.0 | 329.5 | 8.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,500.0 | 1,600.0 | 8.44× faster |
| linspace | 1,024 elements | 6,696.3 | 792.8 | 8.45× faster |
| cumsum | 3 elements | 2,138.5 | 251.5 | 8.50× faster |
| linspace: retstep=True | 512 samples | 6,150.1 | 720.0 | 8.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,701.0 | 1,600.0 | 8.56× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,770.1 | 440.0 | 8.57× faster |
| linspace: dtype=int64 | 8 samples | 6,515.1 | 760.0 | 8.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,845.6 | 6,620.1 | 8.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,905.6 | 6,820.1 | 8.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,420.0 | 280.0 | 8.64× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,900.0 | 680.0 | 8.68× faster |
| prod | 3 elements | 1,963.5 | 225.0 | 8.73× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,430.6 | 6,440.1 | 8.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,965.0 | 680.0 | 8.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,605.6 | 6,785.1 | 8.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,890.1 | 670.0 | 8.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,435.7 | 6,760.0 | 8.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,225.6 | 6,140.1 | 8.83× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 64,285.7 | 7,190.1 | 8.94× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,280.1 | 255.0 | 8.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,785.7 | 6,795.0 | 8.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,125.6 | 6,805.0 | 8.98× faster |
| Output reuse: any | 8 × 3, float64 | 2,520.0 | 280.0 | 9.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,295.7 | 6,675.1 | 9.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,850.7 | 6,705.1 | 9.08× faster |
| mean | 1,024 elements | 4,355.0 | 478.0 | 9.11× faster |
| isposinf | 3 elements | 2,047.0 | 224.0 | 9.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,480.7 | 6,555.0 | 9.23× faster |
| Arguments: unique options | 512 elements | 35,295.3 | 3,820.0 | 9.24× faster |
| Output reuse: all | 8 × 3, float64 | 2,590.0 | 280.0 | 9.25× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,245.4 | 3,590.0 | 9.26× faster |
| unique: return index | 8 elements | 5,815.0 | 625.0 | 9.30× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,955.6 | 6,550.1 | 9.46× faster |
| diagflat | 3 elements | 5,980.1 | 631.0 | 9.48× faster |
| isclose | 1,024 elements | 25,397.8 | 2,676.5 | 9.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,455.1 | 1,200.0 | 9.55× faster |
| amax | 3 elements | 1,658.0 | 172.7 | 9.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| tile | 1,024 elements | 5,359.1 | 547.0 | 9.80× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,365.0 | 240.0 | 9.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.5 | 1,400.0 | 9.86× faster |
| determinant | 3 × 3 | 3,207.4 | 322.3 | 9.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,390.6 | 6,115.1 | 10.04× faster |
| any | 3 elements | 2,796.0 | 275.5 | 10.15× faster |
| linalg.det | 3 × 3 | 3,114.1 | 303.6 | 10.26× faster |
| 3D vector squared distance | pre-existing rows | 1,137.2 | 110.5 | 10.29× faster |
| amin | 3 elements | 1,693.9 | 163.7 | 10.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,885.1 | 950.0 | 10.41× faster |
| squared distance | 3 elements | 1,203.9 | 115.6 | 10.41× faster |
| Output reuse: any | 512 × 3, float64 | 7,915.1 | 760.0 | 10.41× faster |
| linspace: dtype=float64 | 8 samples | 5,730.0 | 550.0 | 10.42× faster |
| Output reuse: all | 512 × 3, float64 | 8,660.1 | 830.0 | 10.43× faster |
| sum | 3 elements | 1,733.0 | 166.0 | 10.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,400.0 | 800.0 | 10.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,640.0 | 250.0 | 10.56× faster |
| 2D vector squared distance | pre-existing rows | 1,148.7 | 108.6 | 10.58× faster |
| cumprod | 3 elements | 1,949.3 | 182.9 | 10.66× faster |
| linspace: dtype=bool | 8 samples | 6,240.0 | 580.0 | 10.76× faster |
| clip | 3 elements | 2,638.4 | 244.7 | 10.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,200.0 | 1,300.0 | 10.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,800.5 | 2,500.0 | 11.12× faster |
| linspace: endpoint=False | 8 samples | 4,935.0 | 440.0 | 11.22× faster |
| linspace: retstep=True | 8 samples | 5,285.1 | 470.0 | 11.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,500.0 | 1,200.0 | 11.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,750.1 | 330.0 | 11.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,800.0 | 330.0 | 11.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,525.2 | 2,180.0 | 11.71× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,230.1 | 190.0 | 11.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,475.3 | 2,170.1 | 11.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,350.0 | 2,500.0 | 11.74× faster |
| any | 1,024 elements | 3,281.0 | 275.5 | 11.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 26,475.3 | 2,210.0 | 11.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,560.0 | 380.0 | 12.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,250.1 | 270.0 | 12.04× faster |
| allclose | 1,024 elements | 28,487.8 | 2,348.5 | 12.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 1,100.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,450.5 | 1,100.0 | 12.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 1,100.0 | 12.36× faster |
| mean | 3 elements | 3,718.5 | 295.5 | 12.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 1,100.0 | 12.64× faster |
| 3D vector distance | pre-existing rows | 2,047.1 | 161.4 | 12.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,855.0 | 380.0 | 12.78× faster |
| linalg.norm | 3 elements | 1,570.8 | 120.8 | 13.00× faster |
| 3D vector length (norm) | pre-existing rows | 1,491.6 | 114.6 | 13.02× faster |
| distance | 3 elements | 2,193.3 | 168.4 | 13.02× faster |
| 2D vector length (norm) | pre-existing rows | 1,493.5 | 114.3 | 13.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D vector distance | pre-existing rows | 2,089.0 | 158.3 | 13.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,750.0 | 1,100.0 | 13.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 1,100.0 | 13.45× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,250.1 | 230.0 | 14.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,970.0 | 280.0 | 14.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| all | 3 elements | 2,410.7 | 168.9 | 14.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.5 | 400.0 | 14.50× faster |
| unravel index | 1,024 elements | 15,799.7 | 1,087.5 | 14.53× faster |
| normalize | 3 elements | 2,461.1 | 165.9 | 14.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,850.0 | 1,000.0 | 14.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,300.3 | 1,430.0 | 14.90× faster |
| argwhere | 3 elements | 2,995.0 | 199.2 | 15.04× faster |
| 3D vector normalization | pre-existing rows | 2,395.4 | 157.9 | 15.17× faster |
| 2D vector normalization | pre-existing rows | 2,407.0 | 155.8 | 15.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,730.0 | 240.0 | 15.54× faster |
| nansum | 3 elements, finite/NaN | 5,934.1 | 381.5 | 15.55× faster |
| Output reuse: mean | 8 × 3, float64 | 5,105.0 | 325.0 | 15.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 349,073.8 | 21,650.2 | 16.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 800.0 | 16.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,950.5 | 800.0 | 16.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 800.0 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.38× faster |
| linspace | 3 elements | 5,309.0 | 320.8 | 16.55× faster |
| roll | 1,024 elements | 11,398.6 | 686.5 | 16.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| tile | 3 elements | 4,590.0 | 260.5 | 17.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| Output reuse: var | 8 × 3, float64 | 11,225.1 | 630.0 | 17.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,300.5 | 800.0 | 17.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 800.0 | 18.00× faster |
| nanmax | 3 elements, finite/NaN | 3,146.0 | 173.5 | 18.13× faster |
| Output reuse: std | 8 × 3, float64 | 11,975.1 | 660.0 | 18.14× faster |
| nanmin | 3 elements, finite/NaN | 3,257.5 | 177.5 | 18.35× faster |
| Array protocol: contains | 3 int64 elements | 1,928.8 | 103.8 | 18.58× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,120.0 | 320.0 | 19.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| roll | 3 elements | 10,543.1 | 531.0 | 19.86× faster |
| unique: axis=0, return counts | 512 × 2 | 229,602.5 | 11,145.2 | 20.60× faster |
| random.randint | 3 elements | 6,654.6 | 320.0 | 20.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,550.0 | 600.0 | 20.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,700.0 | 550.0 | 21.27× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,975.2 | 560.0 | 21.38× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,290.1 | 570.0 | 21.56× faster |
| Arguments: unique equal nan | 8 elements | 11,200.2 | 510.0 | 21.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,025.2 | 855.0 | 22.25× faster |
| std | 3 elements | 13,316.6 | 591.0 | 22.53× faster |
| unique: axis=0, return index | 512 × 2 | 241,197.6 | 10,660.1 | 22.63× faster |
| unique: return counts | 8 elements | 11,330.1 | 500.0 | 22.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 267,017.9 | 11,595.1 | 23.03× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,000.1 | 520.0 | 23.08× faster |
| Arguments: var correction | 8 × 3, float64 | 11,655.2 | 500.0 | 23.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,380.1 | 470.0 | 24.21× faster |
| Arguments: std correction | 8 × 3, float64 | 12,150.1 | 485.0 | 25.05× faster |
| unique | 3 elements | 10,100.0 | 365.9 | 27.60× faster |
| Arguments: unique options | 8 elements | 22,605.2 | 810.1 | 27.90× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,820.2 | 780.0 | 27.97× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,500.0 | 500.0 | 29.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 500.0 | 29.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,800.0 | 500.0 | 31.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,950.0 | 500.0 | 31.90× faster |
| isclose | 3 elements | 20,439.7 | 624.5 | 32.73× faster |
| allclose | 3 elements | 23,589.8 | 409.5 | 57.61× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,025.6 | 950.0 | 60.03× faster |
| unique: axis=0, return index | 8 × 2 | 43,865.5 | 710.0 | 61.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,870.7 | 890.0 | 71.76× faster |
| unique: axis=0, return counts | 8 × 2 | 51,780.6 | 710.0 | 72.93× faster |
| cross | 3 elements | 21,078.7 | 157.7 | 133.66× faster |
| 3D vector cross product | pre-existing rows | 20,339.7 | 151.9 | 133.90× faster |
| Array protocol: repr | 3 int64 elements | 32,562.3 | 172.5 | 188.77× faster |
| coplanar | 4 points | 29,150.8 | 75.0 | 388.68× faster |
| coplanar | 1,024 points | 1,334,365.6 | 1,509.0 | 884.27× faster |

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
