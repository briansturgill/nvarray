# nvarray common-path full benchmark (arm64, darwin)

**Run started** 2026-12-21 10:51 MST on **imac.local**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2304/2437**
Output reuse at or above 2.0× NumPy: **409/620**
Median nvarray vs NumPy: **2.89× faster** · Average nvarray vs NumPy: **4.53× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 23,675.9 | 801,218.4 | 33.84× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,737.2 | 108,070.7 | 12.37× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,747.1 | 108,129.6 | 12.36× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,738.3 | 86,887.2 | 9.94× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,192.0 | 67,121.1 | 7.30× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,550.7 | 46,218.2 | 4.00× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,552.9 | 46,215.2 | 4.00× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,555.1 | 46,211.8 | 4.00× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,560.9 | 46,216.1 | 4.00× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,557.1 | 46,183.8 | 4.00× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,564.2 | 46,210.5 | 4.00× slower |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.6 | 1,197.6 | 3.66× slower |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.4 | 1,188.3 | 3.65× slower |
| count nonzero **NumPy wins** | 16,384 values, packed bool | 757.3 | 2,460.7 | 3.25× slower |
| squared length **NumPy wins** | 16,384 values, packed bool | 758.1 | 2,461.4 | 3.25× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,692.8 | 27,534.5 | 3.17× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,333.3 | 43,216.7 | 2.82× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,593.8 | 43,627.1 | 2.80× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,420.8 | 42,991.7 | 2.79× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,919.9 | 24,764.3 | 2.78× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,919.2 | 24,746.9 | 2.77× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,719.9 | 7,211.9 | 2.65× slower |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,722.3 | 7,211.3 | 2.65× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 9,955.9 | 26,185.7 | 2.63× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 9,969.3 | 26,209.3 | 2.63× slower |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 406.5 | 906.7 | 2.23× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 152,286.4 | 310,151.4 | 2.04× slower |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.1 | 637.3 | 2.00× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,731.1 | 5,386.7 | 1.97× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,728.0 | 5,338.5 | 1.96× slower |
| multiply **NumPy wins** | 1,024 elements | 456.6 | 860.4 | 1.88× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 196,293.7 | 368,830.5 | 1.88× slower |
| linalg.norm **NumPy wins** | 8 × 6, float64, ord='nuc' | 11,859.4 | 22,192.9 | 1.87× slower |
| add **NumPy wins** | 1,024 elements | 457.2 | 855.1 | 1.87× slower |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.2 | 590.7 | 1.82× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 172,515.4 | 305,295.5 | 1.77× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 185,321.4 | 321,976.3 | 1.74× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 198,944.9 | 343,074.5 | 1.72× slower |
| vecdot **NumPy wins** | 1,024 elements | 634.8 | 1,087.3 | 1.71× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,763.3 | 4,631.6 | 1.68× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 198,669.2 | 327,930.5 | 1.65× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,425.3 | 5,604.4 | 1.64× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 10,933.9 | 17,336.4 | 1.59× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 16,782.0 | 26,580.3 | 1.58× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 16,779.8 | 26,574.6 | 1.58× slower |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,879.2 | 17,187.4 | 1.58× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,641.9 | 2,569.5 | 1.56× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,001.8 | 26,568.3 | 1.56× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 17,008.9 | 26,569.6 | 1.56× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,661.9 | 2,584.1 | 1.55× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,985.2 | 4,630.2 | 1.55× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,125.5 | 4,820.3 | 1.54× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 572.6 | 877.9 | 1.53× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 9,683.0 | 14,764.4 | 1.52× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 185,209.5 | 281,049.1 | 1.52× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 582.5 | 882.2 | 1.51× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 3, float64/int64 | 172,265.8 | 254,256.3 | 1.48× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 152,195.6 | 223,946.0 | 1.47× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 575.5 | 844.7 | 1.47× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,592.2 | 5,218.5 | 1.45× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,130.2 | 4,303.2 | 1.37× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,726.6 | 3,741.4 | 1.37× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 152,241.4 | 207,682.3 | 1.36× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,587.9 | 4,890.6 | 1.36× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,598.8 | 11,191.1 | 1.30× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,633.0 | 11,135.4 | 1.29× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,726.8 | 3,505.4 | 1.29× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,560.7 | 4,541.5 | 1.28× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,553.3 | 4,499.3 | 1.27× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 3, float64/int64 | 3,199.6 | 4,009.5 | 1.25× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,021.8 | 10,879.7 | 1.21× slower |
| Array method: max **NumPy wins** | 1,024 elements | 474.4 | 568.5 | 1.20× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 19,237.3 | 23,045.5 | 1.20× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,730.1 | 3,264.2 | 1.20× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,742.2 | 3,262.0 | 1.19× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,554.4 | 4,221.6 | 1.19× slower |
| Array method: min **NumPy wins** | 1,024 elements | 480.8 | 568.4 | 1.18× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,069.0 | 10,683.1 | 1.18× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,382.7 | 10,961.1 | 1.17× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,773.2 | 3,221.1 | 1.16× slower |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 748.0 | 858.6 | 1.15× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 190,855.7 | 218,722.7 | 1.15× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,731.8 | 3,101.4 | 1.14× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,732.6 | 3,101.6 | 1.14× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,741.5 | 3,100.9 | 1.13× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,742.2 | 3,101.2 | 1.13× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 163,794.4 | 183,885.1 | 1.12× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 163,726.3 | 183,447.2 | 1.12× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 324,144.1 | 362,380.2 | 1.12× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 568.7 | 628.3 | 1.10× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 568.5 | 627.9 | 1.10× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,774.1 | 10,761.1 | 1.10× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 21,390.0 | 23,241.5 | 1.09× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,159.0 | 11,026.5 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,156.9 | 9,898.3 | 1.08× slower |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,335.5 | 23,060.4 | 1.08× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 5,077.1 | 5,484.4 | 1.08× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 203,066.1 | 218,277.3 | 1.07× slower |
| linalg.norm **NumPy wins** | 32 × 64, float64, ord=2.5 | 19,120.9 | 20,365.1 | 1.07× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 197,571.7 | 209,871.5 | 1.06× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,896.6 | 9,426.6 | 1.06× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 668.6 | 708.0 | 1.06× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,896.0 | 9,419.3 | 1.06× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 22,194.8 | 23,411.3 | 1.05× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,863.3 | 9,312.3 | 1.05× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,862.5 | 9,290.4 | 1.05× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 196,778.7 | 205,997.5 | 1.05× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 198,683.4 | 207,510.6 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 2,209.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 679.7 | 702.8 | 1.03× slower |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 8,044.9 | 8,318.3 | 1.03× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 172,393.6 | 177,640.3 | 1.03× slower |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 12,095.9 | 12,449.4 | 1.03× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 171,426.0 | 176,204.2 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 2,209.0 | 1.02× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 665.9 | 675.5 | 1.01× slower |
| fmax **NumPy wins** | 1,024 elements | 509.9 | 517.1 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.8 | 60.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.8 | 60.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,679.5 | 7,761.3 | 1.01× slower |
| fmin **NumPy wins** | 1,024 elements | 512.0 | 517.4 | 1.01× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 152,278.4 | 153,874.3 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,680.8 | 7,760.2 | 1.01× slower |
| fmin.different **NumPy wins** | 1,024 elements | 492.2 | 496.9 | 1.01× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,418.6 | 3,449.3 | 1.01× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 152,267.3 | 152,848.4 | 1.00× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 152,206.4 | 152,687.7 | 1.00× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,768.1 | 8,791.3 | 1.00× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 207,075.7 | 207,554.0 | 1.00× slower |
| true divide **NumPy wins** | 1,024 elements | 483.4 | 483.5 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 59.7 | 59.7 | same speed |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 683.8 | 682.9 | 1.00× faster |
| asarray | 1,024 elements | 59.8 | 59.7 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 13,208.5 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.5 | 12,250.0 | 1.00× faster |
| divide | 1,024 elements | 484.4 | 482.6 | 1.00× faster |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 152,194.8 | 151,257.5 | 1.01× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,655.3 | 10,582.4 | 1.01× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 296,578.4 | 294,395.4 | 1.01× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,959.6 | 2,933.9 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,962.0 | 9,875.1 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 2,209.0 | 1.01× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,318.0 | 3,286.1 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 11,707.9 | 1.01× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 152,225.5 | 150,382.3 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,799.5 | 10,668.5 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,977.3 | 10,843.1 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 13,167.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 21,792.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,701.7 | 6,608.2 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,615.1 | 10,444.9 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,083.5 | 9,916.5 | 1.02× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 171,414.0 | 168,471.6 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 2,209.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 21,875.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,045.3 | 11,789.2 | 1.02× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,851.7 | 8,660.2 | 1.02× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,336.8 | 3,263.0 | 1.02× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,169.6 | 6,032.7 | 1.02× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,856.1 | 8,655.5 | 1.02× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,912.6 | 8,707.0 | 1.02× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,867.5 | 8,655.2 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,610.2 | 6,445.7 | 1.03× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,967.6 | 9,715.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,774.9 | 8,546.2 | 1.03× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 659.0 | 641.8 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,885.9 | 8,653.6 | 1.03× faster |
| arcsinh | 1,024 elements | 7,270.3 | 7,080.0 | 1.03× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,907.4 | 8,669.7 | 1.03× faster |
| maximum | 1,024 elements | 497.1 | 483.2 | 1.03× faster |
| minimum | 1,024 elements | 497.2 | 483.2 | 1.03× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,788.0 | 8,539.3 | 1.03× faster |
| arcsin | 1,024 elements | 4,515.1 | 4,387.0 | 1.03× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,788.6 | 8,539.2 | 1.03× faster |
| arctan2 | 1,024 elements | 6,874.1 | 6,678.1 | 1.03× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,792.2 | 8,539.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,584.0 | 13,187.5 | 1.03× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,006.6 | 5,826.5 | 1.03× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,546.9 | 3,439.2 | 1.03× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,375.5 | 3,265.3 | 1.03× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,006.1 | 5,807.9 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,042.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,708.5 | 1.04× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,147.8 | 5,934.1 | 1.04× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,015.5 | 5,799.9 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 12,292.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 10,000.0 | 1.04× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 671.2 | 646.5 | 1.04× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 6,020.1 | 5,797.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 9,458.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,422.7 | 5,207.7 | 1.04× faster |
| log1p | 1,024 elements | 4,586.8 | 4,403.5 | 1.04× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,660.8 | 9,273.1 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 9,958.0 | 1.04× faster |
| logical not | 1,024 elements | 641.9 | 616.1 | 1.04× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 185,271.5 | 177,814.1 | 1.04× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,152.5 | 5,903.0 | 1.04× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,051.3 | 5,802.8 | 1.04× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,158.9 | 5,900.5 | 1.04× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,667.5 | 9,252.3 | 1.04× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,170.0 | 5,904.9 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 9,209.0 | 1.05× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 196,883.9 | 188,364.5 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 9,187.5 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 211.9 | 202.1 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,250.0 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 132,507.2 | 125,926.2 | 1.05× faster |
| arccos | 1,024 elements | 4,173.8 | 3,966.0 | 1.05× faster |
| Array method: reshape | 1,024 elements | 144.6 | 137.4 | 1.05× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,217.4 | 5,900.5 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,783.0 | 5,474.5 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 7,770.5 | 1.06× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,273.1 | 3,098.2 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 8,000.0 | 1.06× faster |
| tan | 1,024 elements | 3,561.0 | 3,361.9 | 1.06× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,914.7 | 2,749.2 | 1.06× faster |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,190.0 | 3,006.4 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,833.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,583.0 | 1.06× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 220,441.2 | 206,864.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 203.7 | 190.7 | 1.07× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 12,106.9 | 11,300.4 | 1.07× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 687.2 | 641.0 | 1.07× faster |
| sinh | 1,024 elements | 3,500.5 | 3,262.0 | 1.07× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 689.6 | 642.4 | 1.07× faster |
| arctan | 1,024 elements | 3,987.4 | 3,703.7 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,145.8 | 4,759.5 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 6,792.0 | 1.09× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,698.8 | 4,312.4 | 1.09× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,917.0 | 3,593.1 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,656.7 | 4,269.6 | 1.09× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,933.1 | 179,419.9 | 1.09× faster |
| Output reuse: vecdot **Below 2.0×** | 512 × 3, float64 | 3,242.6 | 2,966.0 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,652.3 | 4,245.5 | 1.10× faster |
| log10 | 1,024 elements | 3,578.4 | 3,258.6 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,475.4 | 4,073.2 | 1.10× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,465.8 | 8,609.5 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,666.5 | 8,792.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.7 | 76.1 | 1.10× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,980.5 | 2,706.8 | 1.10× faster |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 1,453.6 | 1,319.3 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 2,041.0 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 2,000.0 | 1.10× faster |
| divmod | 1,024 elements | 5,255.3 | 4,750.0 | 1.11× faster |
| log2 | 1,024 elements | 3,308.6 | 2,987.1 | 1.11× faster |
| Array method: tolist | 3 elements | 110.4 | 99.5 | 1.11× faster |
| log | 1,024 elements | 3,252.0 | 2,930.3 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,145.0 | 10,942.7 | 1.11× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 229,289.3 | 206,382.1 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,416.0 | 8,458.0 | 1.11× faster |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,937.8 | 2,638.0 | 1.11× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,164.5 | 1,045.0 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,717.0 | 3,330.0 | 1.12× faster |
| expm1 | 1,024 elements | 3,238.3 | 2,897.3 | 1.12× faster |
| exp | 1,024 elements | 2,756.4 | 2,466.1 | 1.12× faster |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,347.2 | 2,990.6 | 1.12× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 7,737.5 | 6,900.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 9,458.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,539.3 | 59,216.4 | 1.12× faster |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,928.6 | 2,606.1 | 1.12× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,504.8 | 4,891.1 | 1.13× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 4,802.0 | 4,261.0 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,040.0 | 1,807.3 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,512.9 | 46,474.6 | 1.13× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,020.8 | 2,662.8 | 1.13× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,719.1 | 3,275.0 | 1.14× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,023.6 | 7,938.6 | 1.14× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,029.1 | 7,942.2 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,174.8 | 52,927.5 | 1.14× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 3,041.7 | 1.14× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,391.1 | 9,121.7 | 1.14× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,412.4 | 9,104.8 | 1.14× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,736.3 | 2,390.8 | 1.14× faster |
| minimum | 512 × 1, float64 | 421.9 | 368.4 | 1.15× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,091.2 | 2,695.6 | 1.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 2,104.5 | 1.15× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,004.6 | 2,615.6 | 1.15× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,734.5 | 2,378.0 | 1.15× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.7 | 315.4 | 1.15× faster |
| sin out **Below 2.0×** | 512 elements | 1,770.9 | 1,539.6 | 1.15× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,573.6 | 3,101.6 | 1.15× faster |
| sin | 1,024 elements | 2,771.9 | 2,404.2 | 1.15× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 361.5 | 313.3 | 1.15× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,516.3 | 3,047.0 | 1.15× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 363.0 | 314.4 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.7 | 313.5 | 1.16× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 361.4 | 312.3 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 792.0 | 1.16× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 820.8 | 708.3 | 1.16× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 361.1 | 311.6 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,500.0 | 1.16× faster |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,688.2 | 2,316.1 | 1.16× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.9 | 706.3 | 1.16× faster |
| cos | 1,024 elements | 2,850.6 | 2,446.8 | 1.17× faster |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,687.0 | 2,304.6 | 1.17× faster |
| hypot | 1,024 elements | 2,277.5 | 1,952.2 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,250.0 | 1.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,750.0 | 7,479.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,161.8 | 37,726.1 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.6 | 1,064.1 | 1.18× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,714.7 | 2,306.1 | 1.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,770.5 | 7,437.5 | 1.18× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,556.6 | 10,644.8 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 3,208.0 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,269.2 | 5,301.0 | 1.18× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,644.1 | 3,074.9 | 1.19× faster |
| floor divide | 1,024 elements | 5,161.3 | 4,349.3 | 1.19× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,719.4 | 8,995.3 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 2,062.5 | 1.19× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 8,629.4 | 7,236.1 | 1.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,062.5 | 7,583.0 | 1.20× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,977.2 | 2,485.7 | 1.20× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 3,326.4 | 2,772.5 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,875.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 2,083.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 157.2 | 130.8 | 1.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,167.0 | 7,625.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 6,479.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 2,042.0 | 1.20× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,498.8 | 4,567.1 | 1.20× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,503.8 | 4,565.7 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,719.6 | 3,083.4 | 1.21× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,999.0 | 2,478.2 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.3 | 2,558.6 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,097.6 | 89,201.4 | 1.21× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,099.6 | 2,557.5 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 2,062.5 | 1.21× faster |
| Array method: transpose | 3 elements | 157.1 | 129.6 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,120.4 | 2,573.2 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.4 | 82.5 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,263.0 | 88,866.1 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,747.2 | 5,532.6 | 1.22× faster |
| Output reuse: floor divide **Below 2.0×** | 512 × 3, float64 | 8,694.1 | 7,125.4 | 1.22× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,056.8 | 2,504.9 | 1.22× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,057.5 | 2,505.2 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 1,896.0 | 1.23× faster |
| logical xor | 1,024 elements | 976.8 | 792.1 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 82.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,856.2 | 11,181.4 | 1.24× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,857.4 | 3,101.6 | 1.24× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,863.1 | 3,102.5 | 1.25× faster |
| Array method: reshape | 3 elements | 144.5 | 116.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,986.1 | 48,710.8 | 1.25× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,416.0 | 2,715.8 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,604.0 | 9,208.0 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,011.6 | 11,113.2 | 1.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,292.0 | 8,145.5 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,583.5 | 9,167.0 | 1.26× faster |
| right shift | 1,024 elements | 489.4 | 386.2 | 1.27× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,716.5 | 7,651.2 | 1.27× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,712.9 | 7,647.8 | 1.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,584.0 | 8,333.0 | 1.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,270.5 | 8,083.0 | 1.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,562.5 | 8,292.0 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,916.5 | 9,354.5 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 1,750.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 458.0 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 2,250.0 | 1.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,042.0 | 9,417.0 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,340.6 | 1,047.7 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,542.0 | 9,000.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 8,958.5 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 173.3 | 134.7 | 1.29× faster |
| remainder | 1,024 elements | 5,216.1 | 4,041.6 | 1.29× faster |
| mod | 1,024 elements | 5,217.7 | 4,038.6 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 9,125.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,917.0 | 9,187.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.6 | 100.9 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 2,250.0 | 1.31× faster |
| logical and | 1,024 elements | 1,064.6 | 813.7 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 1,750.0 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 711.1 | 542.4 | 1.31× faster |
| operator.right shift | 1,024 elements | 502.4 | 383.2 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 2,250.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 1,833.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,729.5 | 3,583.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,708.0 | 3,542.0 | 1.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,583.0 | 7,208.0 | 1.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 7,395.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 109.0 | 81.9 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,583.0 | 7,187.5 | 1.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.0 | 7,375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,935.1 | 2,940.3 | 1.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 2,209.0 | 1.34× faster |
| Array method: ravel | 3 elements | 97.6 | 72.8 | 1.34× faster |
| Array method: ravel | 1,024 elements | 97.6 | 72.8 | 1.34× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,784.4 | 4,251.1 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,480.4 | 1,086.8 | 1.36× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,389.6 | 3,945.8 | 1.37× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 658,336.1 | 478,301.4 | 1.38× faster |
| zeros | 1,024 elements | 242.2 | 175.9 | 1.38× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,844.0 | 7,141.1 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,625.0 | 3,354.5 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,667.0 | 3,375.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 363.4 | 259.8 | 1.40× faster |
| float64 | scalar 3 | 86.7 | 61.8 | 1.40× faster |
| Column-major output: add | 16 × 8, float64, transposed | 365.8 | 260.3 | 1.41× faster |
| float64 | scalar 1,024 | 86.7 | 61.5 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 354.5 | 1.41× faster |
| ptp | 1,024 elements | 1,537.4 | 1,088.4 | 1.41× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 594.8 | 417.3 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 2,125.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,770.5 | 3,333.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,003.6 | 1,398.8 | 1.43× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 812.5 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,993.3 | 1,384.0 | 1.44× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 2,125.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 365.1 | 252.8 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 504.9 | 348.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 2,042.0 | 1.45× faster |
| integer maximum | 1,024 elements, int64 | 506.3 | 349.4 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 2,084.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 2,125.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,854.5 | 3,334.0 | 1.46× faster |
| bincount | 1,024 elements | 1,559.4 | 1,067.5 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 709.0 | 1.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,292.0 | 9,042.0 | 1.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,709.0 | 9,250.0 | 1.48× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,463.6 | 13,123.1 | 1.48× faster |
| sqrt | 1,024 elements | 600.4 | 402.7 | 1.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,312.5 | 8,917.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,610.6 | 1,074.1 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,397.6 | 931.2 | 1.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,666.5 | 9,083.5 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,653.1 | 1,095.1 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,417.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,458.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,187.5 | 1,416.7 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,241.4 | 1,445.6 | 1.55× faster |
| power | 3 elements | 271.9 | 175.2 | 1.55× faster |
| pow | 3 elements | 271.6 | 175.0 | 1.55× faster |
| nvarray | 1,024 elements | 244.5 | 157.3 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| integer divmod | 1,024 elements, int64 | 2,236.8 | 1,433.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,209.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,229.5 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,062.5 | 8,291.5 | 1.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,417.0 | 8,500.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,099.8 | 1,963.4 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,271.0 | 1,437.5 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.8 | 2,354.2 | 1.58× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,494.7 | 3,469.5 | 1.58× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,960.9 | 3,759.2 | 1.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,416.5 | 8,458.0 | 1.59× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 302.2 | 190.2 | 1.59× faster |
| sqrt out **Below 2.0×** | 512 elements | 437.5 | 275.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,042.0 | 1.59× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,588.1 | 7,888.6 | 1.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,104.5 | 8,209.0 | 1.60× faster |
| iterable | 1,024 elements | 93.4 | 58.5 | 1.60× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 2,828.5 | 1,758.9 | 1.61× faster |
| isfinite | 1,024 elements | 373.4 | 232.1 | 1.61× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 987.2 | 612.5 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| iterable | 3 elements | 93.8 | 58.1 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 541.0 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,329.4 | 3,294.0 | 1.62× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 769.3 | 474.6 | 1.62× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 770.4 | 475.0 | 1.62× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 296.6 | 182.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,334.0 | 2,042.0 | 1.63× faster |
| in-place mod | 1,024 elements | 2,041.0 | 1,250.0 | 1.63× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,065.9 | 20,795.6 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.0 | 7,062.5 | 1.64× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 361.2 | 220.2 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,750.0 | 5,333.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,145.5 | 1,917.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,104.5 | 5,542.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,291.5 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,124.5 | 5,542.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,792.0 | 5,334.0 | 1.65× faster |
| argmax | 1,024 elements | 1,294.3 | 785.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,625.0 | 7,041.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 1,792.0 | 1.65× faster |
| isnan | 1,024 elements | 382.2 | 231.5 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,979.5 | 7,250.0 | 1.65× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 298.9 | 180.8 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 7,250.0 | 1.66× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,056.5 | 7,283.1 | 1.66× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,319.3 | 3,202.0 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.5 | 500.0 | 1.67× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 330.0 | 197.8 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,521.0 | 6,875.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,542.0 | 6,875.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.5 | 1,958.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,875.0 | 7,041.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,167.0 | 1,875.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,895.5 | 7,041.0 | 1.69× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 390.7 | 230.6 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 1,792.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 1,792.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 1,750.0 | 1.70× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,143.8 | 1,258.4 | 1.70× faster |
| amin | 1,024 elements | 911.4 | 533.4 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,062.5 | 1,792.0 | 1.71× faster |
| amax | 1,024 elements | 912.4 | 533.4 | 1.71× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 285.6 | 166.9 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,708.5 | 2,750.0 | 1.71× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.9 | 230.9 | 1.71× faster |
| empty | 1,024 elements | 146.9 | 85.6 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,292.0 | 1,917.0 | 1.72× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.6 | 168.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,667.0 | 2,708.5 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,131.7 | 1,817.4 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,532.6 | 1,468.8 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,533.7 | 1,467.8 | 1.73× faster |
| Array method: copy | 1,024 elements | 339.6 | 196.7 | 1.73× faster |
| isinf | 1,024 elements | 387.1 | 223.7 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,405.3 | 2,544.3 | 1.73× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 283.1 | 163.4 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,128.1 | 1,804.9 | 1.73× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,065.8 | 6,369.3 | 1.74× faster |
| nanmax | 1,024 elements, finite/NaN | 1,636.8 | 942.1 | 1.74× faster |
| integer remainder | 1,024 elements, int64 | 1,860.3 | 1,069.1 | 1.74× faster |
| frombuffer.writable | 3 elements | 146.2 | 84.0 | 1.74× faster |
| integer mod | 1,024 elements, int64 | 1,860.4 | 1,068.5 | 1.74× faster |
| empty | 3 elements | 119.8 | 68.8 | 1.74× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,488.0 | 1,426.9 | 1.74× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,646.3 | 6,667.0 | 1.75× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,645.0 | 6,665.9 | 1.75× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,650.2 | 6,667.5 | 1.75× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,650.0 | 6,666.1 | 1.75× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,645.3 | 6,663.2 | 1.75× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,650.1 | 6,662.8 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,667.0 | 2,667.0 | 1.75× faster |
| nanmin | 1,024 elements, finite/NaN | 1,647.5 | 941.4 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,063.0 | 1,750.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 343.6 | 196.3 | 1.75× faster |
| sin out **Below 2.0×** | 8 elements | 270.8 | 154.2 | 1.76× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 391.3 | 222.8 | 1.76× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 346.6 | 197.2 | 1.76× faster |
| Output reuse: logical and **Below 2.0×** | 512 × 3, float64 | 2,126.0 | 1,207.6 | 1.76× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 404.6 | 229.6 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,970.9 | 5,650.0 | 1.76× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 390.3 | 220.1 | 1.77× faster |
| Output reuse: bitwise and **Below 2.0×** | 512 × 3, int64 | 594.4 | 335.0 | 1.77× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 987.4 | 556.3 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,390.6 | 1,346.7 | 1.78× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,660.9 | 934.6 | 1.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,847.1 | 1,036.3 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,911.8 | 1,632.8 | 1.78× faster |
| nvarray | 3 elements | 130.1 | 72.8 | 1.79× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 399.1 | 223.1 | 1.79× faster |
| Output reuse: bitwise xor **Below 2.0×** | 512 × 3, int64 | 593.5 | 331.2 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,708.0 | 2,625.0 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 150.9 | 84.1 | 1.79× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 387.7 | 215.8 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 383.9 | 213.5 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 388.2 | 215.8 | 1.80× faster |
| zeros | 3 elements | 130.6 | 72.6 | 1.80× faster |
| around.decimals | 1,024 elements | 1,989.0 | 1,104.9 | 1.80× faster |
| Output reuse: bitwise or **Below 2.0×** | 512 × 3, int64 | 593.4 | 329.4 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 264.4 | 146.6 | 1.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,912.5 | 17,125.0 | 1.81× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 275.8 | 152.6 | 1.81× faster |
| round.decimals | 1,024 elements | 1,995.0 | 1,102.1 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,796.4 | 7,060.6 | 1.81× faster |
| multiply | 3 elements | 256.6 | 141.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,183.6 | 1,755.2 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 459.0 | 1.82× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 380.1 | 209.3 | 1.82× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,337.0 | 4,034.5 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,167.8 | 1,740.6 | 1.82× faster |
| linalg.norm | 1,024 elements | 822.9 | 452.0 | 1.82× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 269.0 | 147.6 | 1.82× faster |
| subtract | 3 elements | 254.4 | 139.4 | 1.82× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 766.0 | 417.8 | 1.83× faster |
| concatenate | 1,024 elements | 703.5 | 383.5 | 1.83× faster |
| trunc | 1,024 elements | 416.9 | 226.4 | 1.84× faster |
| subtract | 1,024 elements | 456.3 | 247.3 | 1.85× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.3 | 157.7 | 1.85× faster |
| integer add | 1,024 elements, int64 | 456.0 | 246.5 | 1.85× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 277.2 | 149.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 1,417.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 1,417.0 | 1.85× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.3 | 144.9 | 1.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 2,958.0 | 1.86× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 270.9 | 145.6 | 1.86× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 2,825.6 | 1,514.6 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,187.5 | 1,708.0 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 631.8 | 338.2 | 1.87× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 257.3 | 137.5 | 1.87× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 528.4 | 282.3 | 1.87× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,735.0 | 1,456.2 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.0 | 1,708.0 | 1.88× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,060.9 | 1,095.9 | 1.88× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 390.2 | 207.2 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.0 | 2,562.5 | 1.89× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,332.0 | 1,235.6 | 1.89× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.9 | 673.0 | 1.89× faster |
| square | 1,024 elements | 410.8 | 217.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,646.0 | 2,458.0 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 326.2 | 171.9 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,667.0 | 2,458.0 | 1.90× faster |
| square | 3 elements | 240.4 | 126.5 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,104.0 | 1,632.8 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,524.7 | 1,852.5 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,544.6 | 1,862.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,089.0 | 1,618.3 | 1.91× faster |
| sum | 16,384 values, packed bool | 4,760.0 | 2,489.9 | 1.91× faster |
| argmin | 1,024 elements | 1,297.9 | 678.7 | 1.91× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,365.4 | 51,427.6 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 2,875.0 | 1.91× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 389.2 | 203.3 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,292.0 | 6,937.5 | 1.92× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,537.5 | 802.0 | 1.92× faster |
| add | 3 elements | 258.6 | 134.5 | 1.92× faster |
| dot | 1,024 elements | 506.9 | 263.3 | 1.93× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.9 | 150.2 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,292.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,458.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.5 | 1,458.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 1,458.0 | 1.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,604.5 | 7,000.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 300.0 | 154.2 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 860.1 | 440.0 | 1.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,646.0 | 6,979.5 | 1.96× faster |
| size | 3 elements | 144.8 | 74.0 | 1.96× faster |
| size | 1,024 elements | 145.0 | 74.1 | 1.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,292.0 | 6,792.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 864.3 | 440.7 | 1.96× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 597.0 | 304.2 | 1.96× faster |
| left shift | 1,024 elements | 461.7 | 235.2 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,094.7 | 1,574.9 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 606.3 | 308.3 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,072.3 | 1,560.9 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 461.7 | 234.3 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,458.0 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 849.2 | 430.4 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,666.0 | 1.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,962.5 | 17,129.1 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,099.9 | 2,065.4 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,102.4 | 2,065.4 | 1.99× faster |
| squared length | 1,024 elements | 520.5 | 262.0 | 1.99× faster |
| signbit | 1,024 elements | 359.4 | 180.8 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,108.9 | 2,065.4 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,812.5 | 2,417.0 | 1.99× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 920.0 | 460.9 | 2.00× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,902.7 | 1,454.1 | 2.00× faster |
| interp.periodic | 1,024 elements | 22,044.2 | 11,030.9 | 2.00× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 393.9 | 197.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 458.5 | 2.00× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.5 | 460.2 | 2.00× faster |
| sqrt out | 8 elements | 241.7 | 120.8 | 2.00× faster |
| ndim | 1,024 elements | 120.3 | 60.1 | 2.00× faster |
| ndim | 3 elements | 120.6 | 60.2 | 2.00× faster |
| normalize | 1,024 elements | 1,485.0 | 740.5 | 2.01× faster |
| Output reuse: sin | 8 × 3, float64 | 265.3 | 132.2 | 2.01× faster |
| Output reuse: abs | 512 × 3, float64 | 394.2 | 196.3 | 2.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,354.2 | 17,087.5 | 2.01× faster |
| squared distance | 1,024 elements | 975.2 | 482.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,646.6 | 814.1 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,292.0 | 1,625.0 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,443.8 | 2,191.7 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,018.9 | 1,488.7 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,026.7 | 999.2 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 1,458.0 | 2.03× faster |
| operator.left shift | 1,024 elements | 473.3 | 232.7 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,631.3 | 801.1 | 2.04× faster |
| Arguments: empty like shape | 8 × 3, float64 | 269.8 | 132.2 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,210.4 | 1,082.1 | 2.04× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,193.6 | 4,986.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,013.5 | 983.7 | 2.05× faster |
| integer abs | 1,024 elements, int64 | 400.0 | 195.2 | 2.05× faster |
| invert | 1,024 elements | 405.9 | 197.9 | 2.05× faster |
| 3D vector subtraction | pre-existing rows | 272.0 | 132.6 | 2.05× faster |
| bitwise not | 1,024 elements | 404.2 | 196.6 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,003.9 | 971.5 | 2.06× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 853.0 | 413.5 | 2.06× faster |
| bitwise invert | 1,024 elements | 403.4 | 195.5 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,042.0 | 1,958.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,989.3 | 960.3 | 2.07× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,511.8 | 3,624.1 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,708.0 | 2.07× faster |
| arcsinh | 3 elements | 260.4 | 125.5 | 2.07× faster |
| frombuffer | 1,024 elements | 165.5 | 79.7 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 359.4 | 172.9 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 270.9 | 130.3 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 359.4 | 172.7 | 2.08× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 284.5 | 136.7 | 2.08× faster |
| Array method: flatten | 3 elements | 176.7 | 84.9 | 2.08× faster |
| Array method: copy | 3 elements | 171.3 | 82.3 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.7 | 132.2 | 2.09× faster |
| frombuffer | 3 elements | 166.6 | 79.8 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,057.6 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,973.0 | 944.5 | 2.09× faster |
| arcsin | 3 elements | 246.8 | 118.1 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 722.7 | 345.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,989.7 | 949.5 | 2.10× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 291.3 | 138.9 | 2.10× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 366.6 | 174.8 | 2.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,020.5 | 1,917.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,583.0 | 1,708.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 726.7 | 346.4 | 2.10× faster |
| absolute | 1,024 elements | 411.4 | 196.1 | 2.10× faster |
| ceil | 1,024 elements | 403.6 | 192.3 | 2.10× faster |
| abs | 1,024 elements | 407.8 | 194.2 | 2.10× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 297.2 | 141.5 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,194.0 | 1,043.6 | 2.10× faster |
| squared length | 16,384 values, stepped bool | 5,449.8 | 2,592.1 | 2.10× faster |
| floor | 1,024 elements | 423.9 | 201.5 | 2.10× faster |
| fmin | 3 elements | 273.0 | 129.5 | 2.11× faster |
| integer absolute | 1,024 elements, int64 | 403.5 | 191.4 | 2.11× faster |
| Output reuse: var | 512 × 3, float64 | 12,888.6 | 6,113.4 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 741.9 | 351.6 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 361.3 | 171.2 | 2.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.7 | 130.1 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 6,333.0 | 2.11× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 292.7 | 138.5 | 2.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,458.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 1,458.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,317.7 | 1,096.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,041.5 | 6,167.0 | 2.11× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,588.7 | 151,558.4 | 2.12× faster |
| Column-major output: square | 16 × 8, float64, transposed | 337.0 | 159.1 | 2.12× faster |
| fmax | 3 elements | 273.3 | 128.9 | 2.12× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 322.2 | 151.9 | 2.12× faster |
| reshape | 1,024 elements | 418.3 | 196.9 | 2.12× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.2 | 132.8 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.0 | 6,292.0 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| arctan2 | 3 elements | 264.2 | 124.2 | 2.13× faster |
| matmul | 1,024 elements | 670.9 | 315.3 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.0 | 6,145.5 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,611.0 | 756.7 | 2.13× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 418.4 | 196.3 | 2.13× faster |
| integer subtract | 1,024 elements, int64 | 455.8 | 213.7 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,557.8 | 1,667.8 | 2.13× faster |
| negative | 1,024 elements | 415.6 | 194.7 | 2.13× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 418.7 | 196.1 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 726.7 | 340.2 | 2.14× faster |
| inner | 1,024 elements | 614.5 | 286.6 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,065.4 | 1,429.4 | 2.14× faster |
| empty like | 3 elements | 183.5 | 85.5 | 2.15× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 419.4 | 195.4 | 2.15× faster |
| arange | 1,024 elements | 429.3 | 199.9 | 2.15× faster |
| integer negative | 1,024 elements, int64 | 410.4 | 191.0 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 331.2 | 154.1 | 2.15× faster |
| integer positive | 1,024 elements, int64 | 403.8 | 187.6 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 743.0 | 345.1 | 2.15× faster |
| log1p | 3 elements | 248.5 | 115.2 | 2.16× faster |
| bitwise or | 1,024 elements | 448.4 | 207.7 | 2.16× faster |
| bitwise and | 1,024 elements | 447.9 | 207.4 | 2.16× faster |
| bitwise xor | 1,024 elements | 448.3 | 207.5 | 2.16× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 343.9 | 159.1 | 2.16× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 319.8 | 147.7 | 2.17× faster |
| floor divide | 3 elements | 268.7 | 124.0 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.2 | 410.7 | 2.17× faster |
| Array method: astype | 3 elements | 213.1 | 98.1 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 203.4 | 93.6 | 2.17× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 321.9 | 148.1 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,618.2 | 743.8 | 2.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,198.0 | 1,924.0 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 747.1 | 342.4 | 2.18× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,954.9 | 45,335.6 | 2.18× faster |
| Arguments: var correction | 512 × 3, float64 | 13,206.3 | 6,020.8 | 2.19× faster |
| Array protocol: unpickle | 3 int64 elements | 1,868.3 | 851.7 | 2.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,166.7 | 6,002.1 | 2.19× faster |
| Output reuse: std | 512 × 3, float64 | 13,385.0 | 6,099.2 | 2.19× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 490.3 | 223.2 | 2.20× faster |
| Arguments: empty like shape | 512 × 3, float64 | 302.1 | 137.5 | 2.20× faster |
| rint | 1,024 elements | 411.8 | 187.1 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 428.1 | 194.3 | 2.20× faster |
| true divide | 3 elements | 250.0 | 113.4 | 2.20× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 326.6 | 148.1 | 2.21× faster |
| 3D vector addition | pre-existing rows | 281.0 | 127.3 | 2.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,331.3 | 6,037.5 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 316.2 | 143.1 | 2.21× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,570.3 | 1,615.0 | 2.21× faster |
| signbit | 3 elements | 234.7 | 106.1 | 2.21× faster |
| sign | 1,024 elements | 980.0 | 443.0 | 2.21× faster |
| log10 | 3 elements | 245.8 | 111.1 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 728.8 | 329.4 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 353.7 | 159.8 | 2.21× faster |
| unique | 1,024 elements | 13,572.5 | 6,130.1 | 2.21× faster |
| log2 | 3 elements | 244.7 | 110.4 | 2.22× faster |
| divide | 3 elements | 250.8 | 113.1 | 2.22× faster |
| concatenate | 3 elements | 397.1 | 178.9 | 2.22× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 375.0 | 2.22× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 38,018.7 | 17,087.5 | 2.22× faster |
| arctan | 3 elements | 247.2 | 111.0 | 2.23× faster |
| sinh | 3 elements | 245.9 | 110.4 | 2.23× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,336.8 | 1,047.0 | 2.23× faster |
| where(condition): 1d | 8 elements | 260.5 | 116.7 | 2.23× faster |
| log | 3 elements | 245.0 | 109.5 | 2.24× faster |
| expm1 | 3 elements | 245.1 | 109.4 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 785.3 | 350.3 | 2.24× faster |
| random.rand | 1,024 elements | 3,775.1 | 1,683.4 | 2.24× faster |
| integer add | 3 elements, int64 | 258.8 | 115.3 | 2.24× faster |
| exp | 3 elements | 244.3 | 108.7 | 2.25× faster |
| 2D vector addition | pre-existing rows | 280.2 | 124.5 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,657.4 | 1,620.4 | 2.26× faster |
| integer less | 1,024 elements, int64 | 427.7 | 189.4 | 2.26× faster |
| isinf | 3 elements | 238.5 | 105.6 | 2.26× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 255.0 | 112.9 | 2.26× faster |
| shape | 1,024 elements | 134.9 | 59.7 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.7 | 327.6 | 2.26× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,340.8 | 6,337.3 | 2.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.2 | 203.3 | 2.26× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.2 | 254.2 | 2.27× faster |
| shape | 3 elements | 134.9 | 59.5 | 2.27× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,625.0 | 5,989.6 | 2.27× faster |
| integer equal | 1,024 elements, int64 | 430.7 | 189.3 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 684.6 | 300.8 | 2.28× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.1 | 203.8 | 2.28× faster |
| integer less equal | 1,024 elements, int64 | 431.8 | 189.6 | 2.28× faster |
| Arguments: std correction | 512 × 3, float64 | 13,650.0 | 5,991.7 | 2.28× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 548.4 | 240.7 | 2.28× faster |
| integer operator.positive | 1,024 elements, int64 | 418.9 | 183.1 | 2.29× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 442,190.0 | 193,115.2 | 2.29× faster |
| isnan | 3 elements | 238.4 | 104.1 | 2.29× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 256.1 | 111.8 | 2.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,772.9 | 6,012.5 | 2.29× faster |
| operator.xor | 1,024 elements | 465.6 | 203.2 | 2.29× faster |
| operator.matmul | 1,024 elements | 666.9 | 291.0 | 2.29× faster |
| Output reuse: floor divide | 8 × 3, float64 | 476.0 | 207.7 | 2.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,083.6 | 908.9 | 2.29× faster |
| integer operator.invert | 1,024 elements, int64 | 422.2 | 184.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.6 | 435.7 | 2.30× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.2 | 203.4 | 2.30× faster |
| integer greater | 1,024 elements, int64 | 436.7 | 190.0 | 2.30× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,575.0 | 5,464.5 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 694.7 | 301.8 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 436.7 | 189.6 | 2.30× faster |
| Output reuse: isfinite | 512 × 3, float64 | 350.7 | 152.2 | 2.30× faster |
| isfinite | 3 elements | 238.5 | 103.5 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 591.5 | 256.5 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,659.3 | 1,152.7 | 2.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 550.4 | 238.5 | 2.31× faster |
| copysign | 3 elements | 263.3 | 114.0 | 2.31× faster |
| integer operator.absolute | 1,024 elements, int64 | 425.3 | 184.1 | 2.31× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 187.5 | 2.31× faster |
| integer operator.negative | 1,024 elements, int64 | 418.0 | 180.8 | 2.31× faster |
| fmin.different | 3 elements | 253.9 | 109.8 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 511.1 | 220.9 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,664.6 | 1,150.6 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,665.9 | 1,151.0 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 786.6 | 339.5 | 2.32× faster |
| atleast 1d | 3 elements | 163.6 | 70.6 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 726.6 | 313.5 | 2.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.9 | 96.6 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 726.4 | 313.3 | 2.32× faster |
| Column-major output: add | 16 × 8, int64, transposed | 361.1 | 155.7 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,627.3 | 701.5 | 2.32× faster |
| integer not equal | 1,024 elements, int64 | 441.0 | 189.7 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 777.5 | 334.3 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 916.7 | 393.7 | 2.33× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 378.9 | 162.7 | 2.33× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 390.1 | 167.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 544.4 | 233.6 | 2.33× faster |
| Output reuse: multiply | 512 × 3, float64 | 556.1 | 238.4 | 2.33× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 362.7 | 155.4 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 980.3 | 419.9 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 460.0 | 196.9 | 2.34× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,402.8 | 25,403.1 | 2.34× faster |
| atleast 1d | 1,024 elements | 164.7 | 70.4 | 2.34× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,268.9 | 542.1 | 2.34× faster |
| Output reuse: radians | 8 × 3, float64 | 223.9 | 95.6 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 460.0 | 196.4 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 783.7 | 334.6 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 793.9 | 338.9 | 2.34× faster |
| Output reuse: add | 512 × 3, float64 | 551.5 | 235.4 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 703.4 | 299.8 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.7 | 310.9 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,917.0 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,649.0 | 701.6 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 545.7 | 231.9 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.8 | 309.7 | 2.35× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 363.2 | 154.2 | 2.36× faster |
| copy | 1,024 elements | 445.7 | 189.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,209.0 | 936.7 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 704.9 | 298.5 | 2.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,834.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 964.5 | 408.2 | 2.36× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 365.6 | 154.6 | 2.36× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 371.6 | 157.1 | 2.37× faster |
| integer operator.less | 1,024 elements, int64 | 444.5 | 187.6 | 2.37× faster |
| integer operator.equal | 1,024 elements, int64 | 444.8 | 187.7 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 951.1 | 401.1 | 2.37× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.4 | 187.4 | 2.38× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 367.3 | 154.3 | 2.38× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 368.5 | 154.8 | 2.38× faster |
| reshape | 3 elements | 417.2 | 175.2 | 2.38× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 330.9 | 138.9 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,316.1 | 972.0 | 2.38× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,663.3 | 6,572.9 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 247.3 | 103.7 | 2.38× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 367.5 | 154.0 | 2.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.6 | 242.0 | 2.39× faster |
| Column-major output: less | 16 × 8, float64, transposed | 370.2 | 154.7 | 2.39× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 369.5 | 154.4 | 2.39× faster |
| Output reuse: square | 8 × 3, float64 | 207.8 | 86.7 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.7 | 240.6 | 2.40× faster |
| fromiter | 3 elements | 364.3 | 151.8 | 2.40× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 370.8 | 154.5 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.9 | 241.9 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,609.7 | 670.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 323.6 | 134.6 | 2.40× faster |
| integer remainder | 3 elements, int64 | 257.6 | 107.1 | 2.41× faster |
| integer operator.greater | 1,024 elements, int64 | 455.1 | 189.2 | 2.41× faster |
| integer mod | 3 elements, int64 | 257.7 | 107.0 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 947.4 | 393.2 | 2.41× faster |
| Arguments: bincount weights | 8 elements | 339.4 | 140.8 | 2.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.5 | 239.4 | 2.41× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,118.6 | 6,680.5 | 2.41× faster |
| Arguments: fromiter count | 8 Python integers | 427.8 | 177.1 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,414.7 | 2,241.5 | 2.42× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.9 | 188.5 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 770.8 | 318.7 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,798.6 | 21,400.9 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,383.4 | 5,114.6 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 590.0 | 243.5 | 2.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,393.8 | 5,112.5 | 2.42× faster |
| Output reuse: isinf | 512 × 3, float64 | 369.4 | 152.3 | 2.43× faster |
| integer operator.greater equal | 1,024 elements, int64 | 455.6 | 187.8 | 2.43× faster |
| array | 3 elements | 224.9 | 92.7 | 2.43× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.3 | 152.2 | 2.43× faster |
| operator.divmod | 3 elements | 608.8 | 250.8 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 585.6 | 241.2 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 593.3 | 244.1 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 583.7 | 239.9 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 581.9 | 239.1 | 2.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 478.8 | 196.7 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 485.3 | 199.0 | 2.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,016.6 | 416.7 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,498.5 | 1,023.6 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,246.1 | 918.6 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,552.2 | 1,043.3 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 709.6 | 290.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,482.4 | 1,421.5 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,486.6 | 1,422.5 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 708.0 | 288.7 | 2.45× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,910.6 | 21,554.5 | 2.45× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,049.4 | 6,130.2 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,551.1 | 1,039.1 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 542.9 | 221.1 | 2.46× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,134.8 | 9,010.9 | 2.46× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 710.9 | 289.4 | 2.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 588.2 | 239.4 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 1,000.0 | 2.46× faster |
| copysign | 1,024 elements | 706.7 | 287.5 | 2.46× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 339.3 | 137.8 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,708.5 | 2.46× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 340.4 | 138.2 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,708.0 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,332.4 | 946.3 | 2.46× faster |
| transpose | 16 × 64 | 243.4 | 98.6 | 2.47× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 705.1 | 285.5 | 2.47× faster |
| Output reuse: right shift | 8 × 3, int64 | 419.1 | 169.6 | 2.47× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,065.1 | 6,500.8 | 2.47× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 338.9 | 137.1 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 501.6 | 202.7 | 2.47× faster |
| degrees | 3 elements | 229.6 | 92.7 | 2.48× faster |
| empty like | 1,024 elements | 210.5 | 84.8 | 2.48× faster |
| deg2rad | 3 elements | 229.2 | 92.3 | 2.48× faster |
| transpose | 1 × 3 | 245.5 | 98.6 | 2.49× faster |
| Output reuse: left shift | 8 × 3, int64 | 419.6 | 168.5 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,425.0 | 3,781.3 | 2.49× faster |
| rad2deg | 3 elements | 231.2 | 92.7 | 2.49× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 702.7 | 281.6 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 581.6 | 232.9 | 2.50× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.2 | 83.7 | 2.50× faster |
| in-place mod | 3 elements | 520.5 | 208.0 | 2.50× faster |
| integer divmod | 3 elements, int64 | 600.1 | 239.8 | 2.50× faster |
| where(condition): 1d | 512 elements | 1,095.9 | 437.5 | 2.50× faster |
| radians | 3 elements | 231.1 | 92.1 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,833.0 | 2.51× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,721.8 | 6,657.3 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,393.9 | 6,120.6 | 2.52× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 252.7 | 100.2 | 2.52× faster |
| Array protocol: pickle | 3 int64 elements | 2,772.4 | 1,099.2 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 587.1 | 232.7 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 579.1 | 229.4 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,958.0 | 2.53× faster |
| logical and | 3 elements | 260.8 | 103.1 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 776.7 | 307.0 | 2.53× faster |
| unravel index | 3 elements | 474.4 | 187.3 | 2.53× faster |
| column stack | 1,024 elements | 1,874.2 | 739.6 | 2.53× faster |
| isscalar | 3 elements | 470.2 | 185.5 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 780.1 | 307.6 | 2.54× faster |
| unique: return counts | 512 elements | 7,472.9 | 2,945.8 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 266.1 | 104.7 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 1,000.0 | 2.54× faster |
| logical not | 3 elements | 236.8 | 93.1 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 310.9 | 2.54× faster |
| arccos | 3 elements | 235.4 | 92.4 | 2.55× faster |
| integer floor divide | 3 elements, int64 | 261.4 | 102.6 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 792.5 | 310.5 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,648.7 | 6,130.4 | 2.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,750.0 | 2.56× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,822.8 | 3,442.0 | 2.56× faster |
| isscalar | 1,024 elements | 471.0 | 183.7 | 2.56× faster |
| floor | 3 elements | 233.0 | 90.8 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,487.5 | 579.1 | 2.57× faster |
| count nonzero | 3 elements | 168.2 | 65.4 | 2.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 534.8 | 207.9 | 2.57× faster |
| count nonzero | 128 values, packed bool | 154.4 | 60.0 | 2.57× faster |
| integer operator.add | 3 elements, int64 | 267.4 | 103.8 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 648.8 | 251.6 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 738.8 | 286.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 524.9 | 203.5 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,136.7 | 1,216.0 | 2.58× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,401.7 | 542.5 | 2.58× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 243.4 | 94.2 | 2.58× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 397,968.1 | 153,947.7 | 2.59× faster |
| bincount | 3 elements | 246.1 | 95.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 229.2 | 88.4 | 2.59× faster |
| cos | 3 elements | 238.1 | 91.8 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,854.5 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,271.0 | 2,417.0 | 2.59× faster |
| bitwise invert | 3 elements | 231.8 | 89.3 | 2.60× faster |
| bitwise not | 3 elements | 231.3 | 89.1 | 2.60× faster |
| atleast 2d | 3 elements | 312.8 | 120.2 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 657.4 | 252.6 | 2.60× faster |
| tan | 3 elements | 237.9 | 91.4 | 2.60× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 342.3 | 131.5 | 2.60× faster |
| invert | 3 elements | 232.9 | 89.4 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 574.4 | 220.4 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 575.8 | 220.7 | 2.61× faster |
| 3D vector component-wise division | pre-existing rows | 267.0 | 102.3 | 2.61× faster |
| integer abs | 3 elements, int64 | 231.8 | 88.8 | 2.61× faster |
| sin | 3 elements | 236.6 | 90.5 | 2.61× faster |
| integer negative | 3 elements, int64 | 230.2 | 88.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,938.0 | 1,120.6 | 2.62× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 326.3 | 124.4 | 2.62× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 789.3 | 300.9 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 530.7 | 202.3 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 594.1 | 226.4 | 2.62× faster |
| distance | 1,024 elements | 1,329.2 | 506.2 | 2.63× faster |
| atleast 2d | 1,024 elements | 315.7 | 120.2 | 2.63× faster |
| result type | 3 elements | 134.3 | 51.1 | 2.63× faster |
| ceil | 3 elements | 234.6 | 89.2 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,112.6 | 1,182.9 | 2.63× faster |
| result type | 1,024 elements | 134.5 | 51.1 | 2.63× faster |
| hypot | 3 elements | 258.5 | 98.2 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 621.7 | 236.0 | 2.63× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,949.3 | 739.9 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 768.4 | 290.7 | 2.64× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,283.3 | 485.4 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 3,784.8 | 1,430.3 | 2.65× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,219.9 | 1,972.2 | 2.65× faster |
| Output reuse: sign | 8 × 3, float64 | 217.6 | 82.2 | 2.65× faster |
| unravel index | 1,024 elements | 1,882.8 | 711.0 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 629.2 | 237.5 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 761.4 | 286.8 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 732.1 | 275.7 | 2.66× faster |
| squared length | 128 values, packed bool | 154.4 | 58.1 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 531.0 | 199.8 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 724.3 | 272.5 | 2.66× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,052.1 | 395.8 | 2.66× faster |
| right shift | 3 elements | 253.6 | 95.4 | 2.66× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 659.4 | 247.9 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 146.6 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 530.6 | 199.4 | 2.66× faster |
| sqrt | 3 elements | 228.7 | 85.9 | 2.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,054.1 | 395.9 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.9 | 249.7 | 2.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 650.1 | 244.1 | 2.66× faster |
| in-place right shift | 1,024 elements | 666.0 | 250.0 | 2.66× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,291.7 | 6,109.1 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,667.0 | 1,750.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 776.7 | 291.0 | 2.67× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,768.6 | 2,908.1 | 2.67× faster |
| sign | 3 elements | 238.7 | 89.3 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 628.7 | 235.2 | 2.67× faster |
| 2D vector component-wise division | pre-existing rows | 265.5 | 99.3 | 2.67× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 813.0 | 303.9 | 2.68× faster |
| left shift | 3 elements | 256.3 | 95.8 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 725.3 | 270.8 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 668.0 | 249.4 | 2.68× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,880.7 | 1,075.3 | 2.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,886.2 | 1,077.1 | 2.68× faster |
| searchsorted | 1,024 elements | 8,133.0 | 3,032.8 | 2.68× faster |
| rint | 3 elements | 240.6 | 89.7 | 2.68× faster |
| count nonzero | 1,024 elements | 513.9 | 191.3 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.9 | 231.0 | 2.69× faster |
| 3D vector absolute value | pre-existing rows | 230.4 | 85.7 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,708.0 | 1,750.0 | 2.69× faster |
| 2D vector absolute value | pre-existing rows | 230.6 | 85.7 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 657.6 | 243.9 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.9 | 230.8 | 2.70× faster |
| Output reuse: mean | 512 × 3, float64 | 5,205.4 | 1,925.7 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,063.3 | 2,241.9 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,063.2 | 2,241.5 | 2.70× faster |
| where | 1,024 elements | 1,050.6 | 388.1 | 2.71× faster |
| vstack | 1,024 elements | 1,485.3 | 548.6 | 2.71× faster |
| abs | 3 elements | 234.4 | 86.3 | 2.72× faster |
| diag | 32 elements | 895.2 | 329.4 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 583.0 | 214.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,140.0 | 783.9 | 2.73× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 553.4 | 202.6 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 759.4 | 278.0 | 2.73× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.5 | 142.9 | 2.73× faster |
| absolute | 3 elements | 235.2 | 85.9 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.4 | 224.3 | 2.74× faster |
| maximum | 3 elements | 259.3 | 94.6 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 755.7 | 275.7 | 2.74× faster |
| minimum | 3 elements | 259.6 | 94.7 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 615.2 | 224.3 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 745.9 | 271.8 | 2.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.7 | 242.2 | 2.74× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 597.8 | 217.8 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 716.5 | 260.7 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 665.9 | 241.9 | 2.75× faster |
| trunc | 3 elements | 243.5 | 88.4 | 2.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 611.2 | 221.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,695.6 | 615.2 | 2.76× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,059.7 | 1,110.1 | 2.76× faster |
| flip | 3 elements | 269.4 | 97.6 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 208.5 | 2.76× faster |
| fabs | 3 elements | 239.9 | 86.8 | 2.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,096.0 | 1,119.1 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 660.0 | 238.3 | 2.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.3 | 83.5 | 2.77× faster |
| flip | 1,024 elements | 270.3 | 97.3 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 734.1 | 263.7 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 577.5 | 207.4 | 2.78× faster |
| in-place power | 3 elements | 291.5 | 104.5 | 2.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 681.2 | 243.8 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,857.4 | 1,022.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 713.2 | 254.6 | 2.80× faster |
| Output reuse: concatenate | 8 × 3, float64 | 533.1 | 190.3 | 2.80× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,652.3 | 3,443.5 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.4 | 207.2 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.6 | 205.7 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 777.3 | 276.7 | 2.81× faster |
| nonzero | 3 elements | 346.5 | 123.3 | 2.81× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 624.1 | 222.0 | 2.81× faster |
| integer minimum | 3 elements, int64 | 252.8 | 89.9 | 2.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 683.4 | 242.8 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.7 | 204.1 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.3 | 207.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,980.6 | 702.8 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.9 | 206.4 | 2.82× faster |
| integer maximum | 3 elements, int64 | 253.5 | 89.9 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,116.5 | 1,458.7 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.0 | 204.1 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 723.5 | 256.3 | 2.82× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 579.2 | 205.1 | 2.82× faster |
| column stack | 3 elements | 1,091.5 | 386.5 | 2.82× faster |
| Arguments: astype dtype | 8 × 3, float64 | 237.1 | 83.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 589.8 | 208.7 | 2.83× faster |
| Output reuse: logical not | 8 × 3, float64 | 215.1 | 76.1 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 578.1 | 204.4 | 2.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 866.6 | 306.3 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.3 | 204.4 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 576.8 | 203.8 | 2.83× faster |
| diagonal | 32 × 32 | 402.5 | 142.1 | 2.83× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,046.6 | 1,075.4 | 2.83× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,195.8 | 775.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 777.7 | 274.4 | 2.83× faster |
| Output reuse: floor | 8 × 3, float64 | 209.3 | 73.8 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.5 | 203.1 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 735.8 | 259.1 | 2.84× faster |
| operator.floordiv | 3 elements | 272.6 | 95.9 | 2.84× faster |
| diagonal | 1 × 3 | 403.4 | 141.9 | 2.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 688.0 | 242.0 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 592.4 | 208.3 | 2.84× faster |
| integer operator.remainder | 3 elements, int64 | 265.4 | 93.3 | 2.84× faster |
| ix  | 1,024 elements | 1,299.2 | 456.5 | 2.85× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 876.1 | 307.8 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 580.7 | 203.8 | 2.85× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.3 | 241.9 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 736.7 | 258.5 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.0 | 202.8 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.2 | 203.5 | 2.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 637.2 | 223.2 | 2.85× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.5 | 639.2 | 2.86× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 5,046.6 | 1,764.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,037.8 | 711.6 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 577.1 | 201.5 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.9 | 203.1 | 2.87× faster |
| bool | scalar 3 | 162.0 | 56.5 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 631.2 | 220.1 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.4 | 206.5 | 2.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.8 | 218.4 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,999.0 | 696.0 | 2.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.5 | 222.3 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.6 | 218.1 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.3 | 202.8 | 2.88× faster |
| squeeze | 1 × 3 | 200.7 | 69.6 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 787.1 | 272.8 | 2.89× faster |
| negative | 3 elements | 237.5 | 82.3 | 2.89× faster |
| integer power | 1,024 elements, int64 | 1,812.2 | 627.9 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 759.4 | 263.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.7 | 82.3 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 763.2 | 264.2 | 2.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.5 | 200.2 | 2.89× faster |
| integer pow | 1,024 elements, int64 | 1,813.9 | 627.6 | 2.89× faster |
| arange | 3 elements | 260.2 | 89.9 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.0 | 791.0 | 2.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 621.4 | 214.5 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 717.0 | 247.4 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 596.4 | 205.7 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,785.2 | 960.0 | 2.90× faster |
| integer positive | 3 elements, int64 | 231.6 | 79.8 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 591.6 | 203.8 | 2.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 589.8 | 203.1 | 2.90× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 673.0 | 231.7 | 2.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 586.8 | 201.8 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.4 | 218.1 | 2.91× faster |
| operator.left shift | 3 elements | 271.7 | 93.3 | 2.91× faster |
| Array method: astype | 1,024 elements | 651.2 | 223.5 | 2.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 595.7 | 204.4 | 2.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 601.2 | 206.2 | 2.92× faster |
| operator.right shift | 3 elements | 269.8 | 92.5 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.6 | 216.8 | 2.92× faster |
| bool | scalar 1,024 | 165.0 | 56.4 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 592.0 | 202.3 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.6 | 216.5 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.4 | 217.1 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.4 | 217.1 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 751.1 | 255.9 | 2.94× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,137.5 | 387.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 667.0 | 2.94× faster |
| Array method: sum | 1,024 elements | 581.5 | 197.9 | 2.94× faster |
| fliplr | 3 elements | 235.8 | 80.2 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 762.2 | 259.1 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 601.4 | 204.4 | 2.94× faster |
| positive | 3 elements | 236.1 | 80.2 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.8 | 215.2 | 2.95× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,098.3 | 2,409.1 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.2 | 213.5 | 2.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 609.7 | 206.1 | 2.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.1 | 193.0 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,168.1 | 732.5 | 2.96× faster |
| fliplr | 1,024 elements | 238.0 | 80.4 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,825.0 | 954.1 | 2.96× faster |
| Output reuse: positive | 8 × 3, float64 | 214.4 | 72.4 | 2.96× faster |
| random.uniform | 1,024 elements | 5,098.0 | 1,720.8 | 2.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 682.3 | 230.0 | 2.97× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.0 | 193.7 | 2.97× faster |
| around.decimals | 3 elements | 1,443.1 | 486.0 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.3 | 210.9 | 2.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 683.3 | 229.8 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 242.2 | 81.4 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 625.8 | 210.1 | 2.98× faster |
| Arguments: searchsorted right | 512 elements | 658.3 | 220.8 | 2.98× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 607.6 | 203.5 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 632.5 | 211.6 | 2.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.4 | 190.1 | 2.99× faster |
| logical xor | 3 elements | 258.7 | 86.5 | 2.99× faster |
| ix  | 3 elements | 1,305.5 | 436.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 770.2 | 257.5 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 667.0 | 3.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 250.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 632.5 | 210.6 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,886.1 | 956.7 | 3.02× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 330.1 | 109.4 | 3.02× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 330.1 | 109.4 | 3.02× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 322.3 | 106.8 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 752.8 | 249.0 | 3.02× faster |
| round.decimals | 3 elements | 1,432.7 | 473.5 | 3.03× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 958.3 | 316.6 | 3.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,943.7 | 641.7 | 3.03× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 611.0 | 201.7 | 3.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 2,062.5 | 3.03× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.6 | 220.7 | 3.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.8 | 222.7 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 244.4 | 80.5 | 3.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 754.2 | 248.4 | 3.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.1 | 220.7 | 3.04× faster |
| broadcast arrays | 1,024 elements | 753.4 | 248.1 | 3.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 579.8 | 190.8 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 676.1 | 222.3 | 3.04× faster |
| Output reuse: rint | 8 × 3, float64 | 202.3 | 66.5 | 3.04× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,337.2 | 1,421.6 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,054.2 | 3,945.8 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 735.5 | 240.7 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 750.0 | 3.06× faster |
| logical or | 3 elements | 261.3 | 85.5 | 3.06× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,579.2 | 843.7 | 3.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 727.5 | 237.9 | 3.06× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 586.4 | 191.7 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,319.3 | 758.1 | 3.06× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 574.9 | 187.5 | 3.07× faster |
| linalg.det | 32 × 32 | 4,960.2 | 1,617.7 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 745.8 | 243.2 | 3.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.7 | 591.6 | 3.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 316.7 | 3.08× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,825.9 | 4,813.7 | 3.08× faster |
| take | 1,024 elements | 2,907.2 | 941.1 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 244.2 | 79.0 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 702.1 | 226.6 | 3.10× faster |
| broadcast arrays | 3 elements | 760.5 | 244.6 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,323.7 | 746.4 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 324.1 | 104.1 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 752.8 | 241.7 | 3.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.6 | 217.1 | 3.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.2 | 216.1 | 3.12× faster |
| Output reuse: invert | 8 × 3, int64 | 204.4 | 65.5 | 3.12× faster |
| frombuffer.offset | 3 elements | 323.4 | 103.6 | 3.12× faster |
| diff | 1,024 elements | 1,357.8 | 434.9 | 3.12× faster |
| squared length | 128 values, stepped bool | 204.1 | 65.2 | 3.13× faster |
| determinant | 32 × 32 | 5,066.6 | 1,617.8 | 3.13× faster |
| diag | 3 elements | 656.1 | 209.3 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 738.4 | 235.4 | 3.14× faster |
| integer pow | 3 elements, int64 | 254.4 | 81.1 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 759.9 | 242.2 | 3.14× faster |
| integer power | 3 elements, int64 | 257.9 | 82.1 | 3.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.8 | 66.7 | 3.15× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,086.0 | 2,247.2 | 3.15× faster |
| 2D vector unary plus | pre-existing rows | 240.1 | 76.1 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 697.6 | 220.9 | 3.16× faster |
| 3D vector unary plus | pre-existing rows | 241.1 | 76.2 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.8 | 214.5 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,454.2 | 2,347.9 | 3.17× faster |
| sort | 3 elements, non-monotonic | 525.8 | 165.4 | 3.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.6 | 295.9 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 243.2 | 76.4 | 3.18× faster |
| hstack | 1,024 elements | 1,142.2 | 358.5 | 3.19× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| eye | 32 × 32 | 994.8 | 310.8 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| integer greater equal | 3 elements, int64 | 254.0 | 79.2 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,392.5 | 434.1 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 732.3 | 228.2 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,809.9 | 874.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,811.2 | 874.0 | 3.22× faster |
| integer equal | 3 elements, int64 | 253.6 | 78.8 | 3.22× faster |
| random.rand | 3 elements | 361.1 | 112.1 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.0 | 215.2 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 704.6 | 218.1 | 3.23× faster |
| integer less | 3 elements, int64 | 255.9 | 79.2 | 3.23× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 610.6 | 188.8 | 3.23× faster |
| integer not equal | 3 elements, int64 | 255.0 | 78.8 | 3.24× faster |
| integer greater | 3 elements, int64 | 256.0 | 79.1 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 737.3 | 227.5 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,394.2 | 429.2 | 3.25× faster |
| integer less equal | 3 elements, int64 | 256.0 | 78.8 | 3.25× faster |
| copy | 3 elements | 281.4 | 86.6 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 357.6 | 109.9 | 3.25× faster |
| array | 1,024 elements | 20,037.7 | 6,152.6 | 3.26× faster |
| cumprod | 1,024 elements | 4,461.0 | 1,366.4 | 3.26× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,967.3 | 908.5 | 3.27× faster |
| 3D vector negation | pre-existing rows | 242.1 | 74.1 | 3.27× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 604.7 | 185.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 242.1 | 74.0 | 3.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 450.8 | 137.6 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 688.8 | 210.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 746.4 | 227.1 | 3.29× faster |
| bitwise xor | 3 elements | 255.9 | 77.8 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,691.6 | 818.0 | 3.29× faster |
| less | 3 elements | 263.3 | 80.0 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 300.0 | 3.29× faster |
| positive | 1,024 elements | 634.5 | 192.7 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.7 | 209.8 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,048.3 | 4,254.5 | 3.30× faster |
| bitwise and | 3 elements | 255.0 | 77.2 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.5 | 205.7 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 694.7 | 210.0 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,691.7 | 813.5 | 3.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.4 | 206.7 | 3.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.1 | 208.0 | 3.31× faster |
| integer multiply | 3 elements, int64 | 264.4 | 79.8 | 3.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.3 | 205.9 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.8 | 814.8 | 3.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,572.9 | 3.32× faster |
| equal | 3 elements | 261.0 | 78.6 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,213.1 | 666.0 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,701.3 | 812.8 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,214.8 | 665.7 | 3.33× faster |
| bitwise or | 3 elements | 256.1 | 76.9 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 693.8 | 208.3 | 3.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.4 | 61.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.2 | 205.1 | 3.34× faster |
| greater equal | 3 elements | 263.7 | 78.9 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,709.0 | 1,708.0 | 3.34× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 958.2 | 286.6 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,701.2 | 807.9 | 3.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.6 | 815.1 | 3.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,579.6 | 1,068.8 | 3.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 698.1 | 208.3 | 3.35× faster |
| not equal | 3 elements | 263.6 | 78.6 | 3.35× faster |
| greater | 3 elements | 263.7 | 78.6 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,292.0 | 1,875.0 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,704.4 | 804.8 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,737.6 | 814.6 | 3.36× faster |
| Output reuse: fmin | 8 × 3, float64 | 356.9 | 106.1 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,833.0 | 3.36× faster |
| less equal | 3 elements | 264.2 | 78.5 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 458.0 | 3.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 458.0 | 3.37× faster |
| Output reuse: positive | 512 × 3, float64 | 747.7 | 221.9 | 3.37× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,778.2 | 3,791.6 | 3.37× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 483.4 | 3.37× faster |
| mod | 3 elements | 268.6 | 79.5 | 3.38× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,662.5 | 7,583.3 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.5 | 1,834.0 | 3.39× faster |
| remainder | 3 elements | 269.5 | 79.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,792.0 | 1,708.5 | 3.39× faster |
| Output reuse: divide | 8 × 3, float64 | 346.0 | 101.9 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,229.0 | 1,833.0 | 3.40× faster |
| integer subtract | 3 elements, int64 | 263.3 | 77.4 | 3.40× faster |
| stack | 1,024 elements | 1,580.7 | 464.6 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.2 | 203.3 | 3.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.4 | 60.0 | 3.41× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,678.5 | 1,078.1 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,270.5 | 958.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,708.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 500.0 | 3.42× faster |
| flatnonzero | 3 elements | 590.5 | 172.8 | 3.42× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.0 | 202.8 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| rollaxis | 1 × 3 | 397.5 | 115.8 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,875.0 | 1,709.0 | 3.44× faster |
| clip | 1,024 elements | 1,874.8 | 544.8 | 3.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.1 | 61.3 | 3.44× faster |
| Array method: prod | 3 elements | 440.5 | 127.9 | 3.44× faster |
| rollaxis | 16 × 64 | 398.6 | 115.7 | 3.45× faster |
| integer operator.less | 3 elements, int64 | 272.2 | 79.0 | 3.45× faster |
| intp | scalar 1,024 | 189.3 | 54.9 | 3.45× faster |
| integer operator.greater equal | 3 elements, int64 | 272.5 | 79.0 | 3.45× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.6 | 61.0 | 3.45× faster |
| integer operator.equal | 3 elements, int64 | 271.5 | 78.6 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.0 | 1,542.0 | 3.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.8 | 287.5 | 3.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,117.7 | 1,477.0 | 3.46× faster |
| integer operator.not equal | 3 elements, int64 | 273.3 | 78.7 | 3.47× faster |
| int64 | scalar 1,024 | 190.6 | 54.8 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,334.0 | 958.0 | 3.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 702.5 | 201.8 | 3.48× faster |
| eye | 2 × 2 | 688.2 | 197.5 | 3.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 212.3 | 60.9 | 3.49× faster |
| int64 | scalar 3 | 192.0 | 55.0 | 3.49× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,561.8 | 1,019.9 | 3.49× faster |
| integer operator.less equal | 3 elements, int64 | 273.9 | 78.4 | 3.49× faster |
| intp | scalar 3 | 192.2 | 55.0 | 3.49× faster |
| full | 1,024 elements | 656.3 | 187.8 | 3.49× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,491.7 | 7,577.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,896.0 | 542.0 | 3.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 703.9 | 201.2 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 1,024.1 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 250.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| integer operator.greater | 3 elements, int64 | 274.2 | 78.3 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.1 | 493.7 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 458.0 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 373.0 | 106.4 | 3.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,741.7 | 495.9 | 3.51× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,418.1 | 969.6 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,466.0 | 982.1 | 3.53× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,793.7 | 7,845.8 | 3.54× faster |
| Output reuse: subtract | 8 × 3, float64 | 352.0 | 99.3 | 3.54× faster |
| equal | 1,024 elements | 672.7 | 189.4 | 3.55× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,027.6 | 1,133.4 | 3.55× faster |
| greater | 1,024 elements | 675.3 | 189.9 | 3.56× faster |
| not equal | 1,024 elements | 675.2 | 189.8 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,854.0 | 1,645.5 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,854.5 | 1,645.5 | 3.56× faster |
| Array method: prod | 1,024 elements | 1,755.2 | 493.3 | 3.56× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,927.1 | 7,845.8 | 3.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,065.1 | 1,422.6 | 3.56× faster |
| greater equal | 1,024 elements | 675.3 | 189.6 | 3.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,068.5 | 1,422.7 | 3.56× faster |
| less equal | 1,024 elements | 674.9 | 189.4 | 3.56× faster |
| less | 1,024 elements | 675.4 | 189.4 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,541.5 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 582.9 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,958.0 | 1,667.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,562.5 | 1,833.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,562.5 | 1,833.0 | 3.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,004.2 | 7,820.9 | 3.58× faster |
| vstack | 3 elements | 1,185.7 | 330.8 | 3.58× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,799.1 | 501.9 | 3.58× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 444.5 | 124.0 | 3.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,130.0 | 315.2 | 3.59× faster |
| Array method: max | 3 elements | 390.9 | 109.0 | 3.59× faster |
| diff | 3 elements | 1,161.4 | 323.7 | 3.59× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 209.0 | 3.59× faster |
| Array protocol: iter | 3 int64 elements | 424.6 | 118.3 | 3.59× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,129.2 | 7,820.8 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| Output reuse: abs | 8 × 3, float64 | 211.0 | 58.6 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,604.0 | 1,834.0 | 3.60× faster |
| Output reuse: multiply | 8 × 3, float64 | 357.9 | 99.3 | 3.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 542.0 | 3.61× faster |
| Output reuse: negative | 8 × 3, float64 | 210.9 | 58.3 | 3.62× faster |
| Array method: min | 3 elements | 390.5 | 107.9 | 3.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,519.0 | 971.0 | 3.62× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 565.5 | 156.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,792.0 | 3.63× faster |
| Output reuse: round | 512 × 3, float64 | 755.6 | 208.0 | 3.63× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,573.0 | 431.3 | 3.65× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 445.9 | 122.1 | 3.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,979.5 | 541.0 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 400.4 | 109.4 | 3.66× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,807.7 | 1,312.8 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,958.5 | 1,625.0 | 3.67× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,752.7 | 3,476.9 | 3.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 394.6 | 107.4 | 3.67× faster |
| trace | 32 × 32 | 697.6 | 189.7 | 3.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.4 | 869.8 | 3.68× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,588.8 | 431.8 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,520.5 | 1,500.0 | 3.68× faster |
| integer operator.subtract | 3 elements, int64 | 266.9 | 72.5 | 3.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,202.3 | 869.8 | 3.68× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,585.9 | 430.2 | 3.69× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 401.0 | 108.7 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.2 | 258.3 | 3.69× faster |
| full like | 1,024 elements | 762.0 | 206.0 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.1 | 237.5 | 3.70× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,598.1 | 431.6 | 3.70× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.0 | 73.4 | 3.71× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.2 | 73.7 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,792.0 | 1,562.0 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,996.3 | 804.0 | 3.73× faster |
| operator.xor | 3 elements | 274.7 | 73.7 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,604.5 | 1,500.0 | 3.74× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,013.5 | 806.0 | 3.74× faster |
| Output reuse: amax | 512 × 3, float64 | 6,585.1 | 1,756.5 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| integer operator.multiply | 3 elements, int64 | 273.2 | 72.7 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,270.5 | 1,666.0 | 3.76× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,441.7 | 1,441.7 | 3.77× faster |
| Output reuse: add | 8 × 3, float64 | 352.2 | 93.3 | 3.77× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,971.5 | 3,957.0 | 3.78× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 209.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 500.0 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,466.7 | 1,437.5 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| array equiv | 3 elements | 929.3 | 243.9 | 3.81× faster |
| Arguments: index tuple | 8 × 3, float64 | 944.3 | 247.7 | 3.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,843.8 | 483.3 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,714.6 | 1,233.3 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 479.5 | 3.82× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 562,680.1 | 146,991.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| Array method: any | 3 elements | 727.5 | 189.8 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 1,625.0 | 3.83× faster |
| Output reuse: argmin | 8 × 3, float64 | 574.3 | 149.6 | 3.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,501.8 | 650.7 | 3.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.5 | 650.1 | 3.84× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.7 | 650.1 | 3.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,498.4 | 649.7 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,625.0 | 3.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 649.7 | 3.85× faster |
| identity | 32 × 32 | 1,251.9 | 325.4 | 3.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,501.6 | 649.9 | 3.85× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 443.4 | 115.1 | 3.85× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 793.6 | 205.6 | 3.86× faster |
| Arguments: take clip | 8 × 3, float64 | 706.9 | 183.1 | 3.86× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,670.8 | 691.7 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 688.2 | 178.2 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.8 | 212.5 | 3.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 349.7 | 90.4 | 3.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,724.1 | 961.1 | 3.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,812.5 | 1,500.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.1 | 130.4 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,312.5 | 1,625.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,147.9 | 1,837.5 | 3.89× faster |
| repeat | 1,024 elements | 1,267.2 | 325.4 | 3.89× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,981.5 | 7,184.5 | 3.89× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,561.8 | 3,476.6 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,593.1 | 662.1 | 3.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,594.6 | 662.1 | 3.92× faster |
| logical or | 1,024 elements | 1,065.4 | 271.7 | 3.92× faster |
| array equiv | 1,024 elements | 1,390.3 | 353.9 | 3.93× faster |
| Array method: all | 1,024 elements | 1,072.5 | 272.9 | 3.93× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 433.9 | 109.8 | 3.95× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,383.6 | 349.8 | 3.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,672.6 | 1,180.9 | 3.96× faster |
| ravel multi index | 3 elements | 609.2 | 153.9 | 3.96× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,194.9 | 13,664.4 | 3.97× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,312.5 | 583.0 | 3.97× faster |
| around | 1,024 elements | 785.4 | 197.9 | 3.97× faster |
| array equal | 3 elements | 791.5 | 199.3 | 3.97× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.7 | 57.0 | 3.98× faster |
| ones | 1,024 elements | 708.0 | 177.5 | 3.99× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.8 | 562.5 | 3.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.8 | 129.8 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 648.8 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.2 | 132.2 | 4.02× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.9 | 132.1 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.4 | 543.7 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.1 | 130.6 | 4.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.4 | 647.5 | 4.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,606.4 | 648.1 | 4.02× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,810.4 | 42,706.3 | 4.02× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,614.1 | 649.6 | 4.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.8 | 647.1 | 4.03× faster |
| Output reuse: prod | 512 × 3, float64 | 3,786.3 | 940.2 | 4.03× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,606.3 | 646.8 | 4.03× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,556.8 | 385.5 | 4.04× faster |
| trace | 1 × 3 | 699.8 | 173.1 | 4.04× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,558.0 | 384.4 | 4.05× faster |
| Arguments: index range | 512 × 3, float64 | 17,154.1 | 4,231.2 | 4.05× faster |
| Output reuse: argmax | 8 × 3, float64 | 571.5 | 140.9 | 4.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,164.6 | 533.3 | 4.06× faster |
| cross | 1,024 × 3 | 14,988.1 | 3,688.0 | 4.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,311.5 | 814.5 | 4.07× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 624.1 | 153.5 | 4.07× faster |
| integer divide | 3 elements, int64 | 548.7 | 134.9 | 4.07× faster |
| integer true divide | 3 elements, int64 | 539.3 | 132.5 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.6 | 132.9 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,353.3 | 15,516.2 | 4.08× faster |
| array equal | 1,024 elements | 1,255.0 | 307.2 | 4.09× faster |
| round | 1,024 elements | 758.9 | 185.7 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 458.0 | 4.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 942.9 | 230.3 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,459.0 | 1,333.0 | 4.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.5 | 135.1 | 4.10× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,581.9 | 384.8 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 375.0 | 4.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,468.3 | 356.9 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.3 | 126.2 | 4.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 1,458.0 | 4.12× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,052.5 | 10,947.0 | 4.12× faster |
| Output reuse: maximum | 8 × 3, float64 | 360.7 | 87.5 | 4.12× faster |
| Output reuse: minimum | 8 × 3, float64 | 360.4 | 87.4 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 712.4 | 172.7 | 4.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,896.0 | 459.0 | 4.13× faster |
| divmod | 3 elements | 611.4 | 148.0 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,520.5 | 1,333.0 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 760.2 | 183.5 | 4.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,705.9 | 652.8 | 4.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 727.3 | 174.8 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.9 | 131.9 | 4.16× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 716.3 | 171.6 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.5 | 459.0 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 459.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 458.0 | 4.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.9 | 1,116.9 | 4.19× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,098.3 | 262.1 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.6 | 124.9 | 4.20× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 806.7 | 191.8 | 4.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,859.2 | 4,707.0 | 4.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.5 | 121.7 | 4.22× faster |
| meshgrid | two 32-element vectors | 6,409.6 | 1,518.4 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 375.0 | 4.22× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,686.7 | 11,751.9 | 4.23× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 613.5 | 145.0 | 4.23× faster |
| cumsum | 1,024 elements | 4,513.0 | 1,066.2 | 4.23× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,839.6 | 670.8 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.5 | 128.3 | 4.24× faster |
| 2D vector addition | indexed row, tuple as right operand | 530.7 | 125.2 | 4.24× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,565.6 | 368.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 805.8 | 188.7 | 4.27× faster |
| interp.unordered | 3 elements | 521.3 | 122.0 | 4.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,136.4 | 265.5 | 4.28× faster |
| Output reuse: not equal | 512 × 3, float64 | 920.3 | 215.0 | 4.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 32,343.8 | 7,552.1 | 4.28× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,966.7 | 458.3 | 4.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.5 | 127.8 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 207.0 | 48.2 | 4.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 32,475.0 | 7,550.0 | 4.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,654.2 | 383.4 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.5 | 124.4 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 208.3 | 48.2 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,708.0 | 625.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 375.0 | 4.33× faster |
| Array protocol: iter | 1,024 int64 elements | 20,089.8 | 4,632.4 | 4.34× faster |
| 3D vector addition | indexed row, tuple as right operand | 554.1 | 127.5 | 4.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,248.6 | 1,434.9 | 4.35× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 204.8 | 46.9 | 4.37× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,927.4 | 1,586.0 | 4.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 191.1 | 43.6 | 4.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,559.7 | 811.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 417.0 | 4.40× faster |
| identity | 2 × 2 | 934.5 | 211.9 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 207.0 | 46.9 | 4.41× faster |
| Array method: mean | 1,024 elements | 1,388.8 | 313.8 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.0 | 583.5 | 4.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,641.6 | 370.8 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,584.0 | 583.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,633.5 | 817.7 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.8 | 504.2 | 4.45× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,502.6 | 8,849.5 | 4.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 354.5 | 4.47× faster |
| Arguments: searchsorted right | 8 elements | 626.8 | 140.2 | 4.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,395.3 | 982.3 | 4.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,643.7 | 814.3 | 4.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,647.5 | 815.1 | 4.47× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,784.4 | 845.6 | 4.48× faster |
| indices | 32 × 32 | 2,101.5 | 468.1 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 584.0 | 4.49× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,659.0 | 813.0 | 4.50× faster |
| interp | 3 elements | 522.4 | 115.8 | 4.51× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,641.8 | 362.4 | 4.53× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,995.1 | 5,505.6 | 4.54× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 835.4 | 183.9 | 4.54× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 189.5 | 41.7 | 4.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,666.7 | 366.6 | 4.55× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 458.0 | 4.55× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,405.6 | 307.9 | 4.57× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,397.4 | 306.1 | 4.57× faster |
| integer operator.true divide | 3 elements, int64 | 551.6 | 120.8 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 291.5 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 688.0 | 150.4 | 4.57× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.3 | 175.8 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 689.3 | 150.4 | 4.58× faster |
| Output reuse: less | 512 × 3, float64 | 915.3 | 199.5 | 4.59× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,112.8 | 894.4 | 4.60× faster |
| Output reuse: greater | 512 × 3, float64 | 916.9 | 199.3 | 4.60× faster |
| Output reuse: greater equal | 512 × 3, float64 | 917.1 | 199.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 629.6 | 136.4 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 638.0 | 138.0 | 4.62× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,711.8 | 586.1 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 636.1 | 137.4 | 4.63× faster |
| Output reuse: less equal | 512 × 3, float64 | 921.4 | 199.0 | 4.63× faster |
| Output reuse: equal | 512 × 3, float64 | 923.0 | 199.2 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 641.3 | 138.4 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 637.0 | 137.4 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| Arguments: fromiter count | 512 Python integers | 5,987.5 | 1,287.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 635.4 | 136.6 | 4.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 364.6 | 78.3 | 4.66× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,708.3 | 366.7 | 4.66× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,977.1 | 1,066.7 | 4.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 375.0 | 4.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,169.3 | 461.9 | 4.70× faster |
| Output reuse: less | 8 × 3, float64 | 363.5 | 77.3 | 4.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 629.2 | 133.8 | 4.70× faster |
| Arguments: index range | 8 × 3, float64 | 1,255.0 | 266.7 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 630.5 | 133.8 | 4.71× faster |
| prod | 1,024 elements | 2,157.3 | 457.6 | 4.71× faster |
| Output reuse: greater | 8 × 3, float64 | 364.6 | 77.3 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,168.1 | 459.3 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 627.1 | 132.8 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,897.9 | 1,458.3 | 4.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.7 | 458.0 | 4.73× faster |
| full | 3 elements | 492.4 | 103.9 | 4.74× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 654.4 | 138.0 | 4.74× faster |
| Output reuse: equal | 8 × 3, float64 | 364.7 | 76.9 | 4.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 366.9 | 77.3 | 4.75× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 741.1 | 155.8 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| where | 3 elements | 520.4 | 109.4 | 4.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,143.8 | 450.0 | 4.76× faster |
| broadcast shapes | 3 elements | 778.1 | 162.9 | 4.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.6 | 92.0 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place left shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,396.0 | 500.0 | 4.79× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,065.6 | 2,932.9 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.6 | 92.8 | 4.81× faster |
| zeros like | 1,024 elements | 799.9 | 166.2 | 4.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 369.9 | 76.8 | 4.82× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,609.4 | 8,630.9 | 4.82× faster |
| ones like | 1,024 elements | 883.3 | 183.1 | 4.82× faster |
| broadcast shapes | 1,024 elements | 782.6 | 162.1 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 500.0 | 4.83× faster |
| moveaxis | 16 × 64 | 1,574.2 | 324.9 | 4.85× faster |
| moveaxis | 1 × 3 | 1,577.5 | 325.4 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 270.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D vector addition | existing row, tuple as left operand | 459.9 | 94.7 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.9 | 92.5 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,864.6 | 1,000.0 | 4.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.0 | 92.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| full like | 3 elements | 599.6 | 123.1 | 4.87× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,152.0 | 645.8 | 4.88× faster |
| vecdot | 3 elements | 479.2 | 98.1 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 375.0 | 4.89× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,640.2 | 742.3 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.8 | 92.5 | 4.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,667.0 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,666.5 | 541.5 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.4 | 94.1 | 4.92× faster |
| Array method: sum | 3 elements | 385.2 | 78.2 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 541.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| matmul | 3 elements | 526.6 | 106.7 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,770.8 | 358.4 | 4.94× faster |
| flatnonzero | 1,024 elements | 2,630.7 | 532.4 | 4.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,479.5 | 500.0 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 741.2 | 149.4 | 4.96× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,329.6 | 6,113.0 | 4.96× faster |
| nonzero | 1,024 elements | 2,386.1 | 480.8 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.5 | 520.5 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 742.2 | 149.4 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.0 | 95.0 | 4.97× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,517.6 | 3,927.8 | 4.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,335.5 | 268.4 | 4.98× faster |
| fromiter | 1,024 elements | 11,799.7 | 2,370.3 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 690,020.9 | 137,953.0 | 5.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.7 | 88.3 | 5.00× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,020.5 | 2,000.0 | 5.01× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,020.5 | 2,000.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.5 | 94.6 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.0 | 94.6 | 5.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.1 | 666.2 | 5.03× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,688.1 | 1,926.9 | 5.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.4 | 666.3 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.2 | 94.7 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 479.5 | 5.04× faster |
| 3D vector addition | existing row, tuple as left operand | 482.7 | 95.6 | 5.05× faster |
| 2D vector addition | existing row, tuple as right operand | 457.0 | 90.2 | 5.07× faster |
| repeat | 3 elements | 559.1 | 110.3 | 5.07× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 580.5 | 114.4 | 5.07× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 162.5 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,213.5 | 238.9 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,218.7 | 238.9 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 829.1 | 162.5 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,931.6 | 770.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.5 | 520.5 | 5.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.3 | 505.5 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.5 | 583.0 | 5.15× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.6 | 90.6 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 541.0 | 5.16× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,037.5 | 5,820.8 | 5.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 250.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,362.0 | 648.8 | 5.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 562.5 | 5.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.6 | 500.3 | 5.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.9 | 500.2 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 682.3 | 131.2 | 5.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,393.1 | 652.0 | 5.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,370.9 | 647.5 | 5.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,369.0 | 647.1 | 5.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 648.1 | 5.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,368.7 | 646.8 | 5.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,369.6 | 646.6 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 583.0 | 5.22× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 319.2 | 61.1 | 5.22× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,179.4 | 2,903.5 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 542.0 | 5.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,834.0 | 541.5 | 5.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| stack | 3 elements | 1,242.3 | 236.9 | 5.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,312.5 | 250.0 | 5.25× faster |
| Output reuse: stack | 8 × 3, float64 | 1,485.5 | 282.8 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 689.3 | 131.2 | 5.25× faster |
| 3D vector addition | existing row, tuple as right operand | 480.2 | 91.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| integer operator.matmul | 3 elements, int64 | 494.8 | 93.7 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| sum | 1,024 elements | 1,045.4 | 197.8 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,541.0 | 291.5 | 5.29× faster |
| all | 1,024 elements | 1,477.8 | 279.5 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,645.5 | 500.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 712.0 | 134.4 | 5.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,189.5 | 4,554.2 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 302.5 | 56.9 | 5.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 250.0 | 5.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,283.3 | 4,541.7 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,445.3 | 270.0 | 5.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,110.3 | 6,175.0 | 5.36× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,212.5 | 412.5 | 5.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,375.0 | 1,000.0 | 5.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.5 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,452.2 | 266.8 | 5.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,204.2 | 404.2 | 5.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,485.4 | 6,127.0 | 5.47× faster |
| random.randint | 1,024 elements | 8,439.0 | 1,540.0 | 5.48× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,386.0 | 981.6 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 675.5 | 122.4 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,195.8 | 216.0 | 5.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,370.8 | 4,581.3 | 5.54× faster |
| meshgrid | two 3-element vectors | 5,894.9 | 1,063.7 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,618.5 | 652.3 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 129.1 | 5.55× faster |
| broadcast to | 1,024 elements | 1,392.6 | 250.8 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,325.7 | 238.6 | 5.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,358.6 | 244.5 | 5.56× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 554.8 | 99.7 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,718.1 | 668.0 | 5.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,720.5 | 668.3 | 5.57× faster |
| degrees | 1,024 elements | 1,271.2 | 228.1 | 5.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.0 | 500.0 | 5.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 250.0 | 5.58× faster |
| argwhere | 1,024 elements | 3,749.0 | 669.9 | 5.60× faster |
| linspace: dtype=float64 | 512 samples | 3,037.5 | 541.7 | 5.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,829.1 | 504.2 | 5.61× faster |
| rad2deg | 1,024 elements | 1,273.2 | 226.8 | 5.61× faster |
| broadcast to | 3 elements | 1,412.7 | 251.5 | 5.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,685.4 | 4,570.9 | 5.62× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,570.8 | 4,547.9 | 5.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 229.5 | 5.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,358.0 | 241.0 | 5.63× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 542.0 | 5.69× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,300.0 | 404.2 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,445.8 | 429.2 | 5.70× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,868.7 | 4,525.0 | 5.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,241.1 | 740.7 | 5.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,165.7 | 727.5 | 5.73× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 125.0 | 5.73× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.9 | 793.9 | 5.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,223.3 | 213.2 | 5.74× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,689.9 | 816.8 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| zeros like: dtype=bool | 512 elements | 766.7 | 133.3 | 5.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,218.7 | 558.3 | 5.77× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 458.0 | 5.78× faster |
| zeros like: dtype=int | 8 elements | 722.9 | 125.0 | 5.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,238.3 | 213.2 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 458.0 | 5.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 500.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,189.3 | 545.7 | 5.84× faster |
| tile | 1,024 elements | 1,871.1 | 319.9 | 5.85× faster |
| Output reuse: amin | 512 × 3, float64 | 6,577.7 | 1,122.9 | 5.86× faster |
| Array method: any | 1,024 elements | 1,125.5 | 191.9 | 5.87× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,702.1 | 289.6 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 333.0 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 375.0 | 5.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.1 | 569.7 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.0 | 417.0 | 5.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,137.5 | 362.5 | 5.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 458.0 | 5.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 458.0 | 5.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,827.3 | 477.3 | 5.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.9 | 564.8 | 5.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.5 | 564.1 | 5.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.3 | 350.0 | 5.95× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,979.0 | 500.0 | 5.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 991.2 | 166.3 | 5.96× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 991.7 | 166.3 | 5.96× faster |
| argsort | 3 elements, non-monotonic | 718.3 | 120.3 | 5.97× faster |
| array split | 1,024 elements | 3,535.1 | 591.1 | 5.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 479.5 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| operator.matmul | 3 elements | 513.6 | 85.6 | 6.00× faster |
| deg2rad | 1,024 elements | 1,270.2 | 211.3 | 6.01× faster |
| searchsorted | 3 elements | 582.8 | 96.8 | 6.02× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 83.0 | 6.02× faster |
| interp.unordered | 1,024 elements | 52,172.4 | 8,640.0 | 6.04× faster |
| split | 1,024 elements | 3,891.3 | 642.9 | 6.05× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 441.4 | 72.9 | 6.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 250.0 | 6.08× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 428.4 | 70.4 | 6.09× faster |
| take | 3 elements | 592.9 | 97.4 | 6.09× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,662.1 | 2,243.7 | 6.09× faster |
| inner | 3 elements | 471.5 | 77.4 | 6.09× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,198.1 | 11,851.0 | 6.09× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 440.8 | 72.3 | 6.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,968.7 | 650.1 | 6.10× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 441.4 | 72.3 | 6.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,969.7 | 650.1 | 6.11× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 428.2 | 70.1 | 6.11× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 441.7 | 72.3 | 6.11× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 443.6 | 72.5 | 6.12× faster |
| expand dims | 3 elements | 929.4 | 151.7 | 6.13× faster |
| Output reuse: stack | 512 × 3, float64 | 6,065.9 | 989.9 | 6.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 337.5 | 6.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,704.2 | 277.1 | 6.15× faster |
| expand dims | 1,024 elements | 929.5 | 151.1 | 6.15× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 441.1 | 71.6 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,695.8 | 275.0 | 6.17× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 441.7 | 71.6 | 6.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,008.8 | 649.6 | 6.17× faster |
| around | 3 elements | 612.4 | 99.2 | 6.17× faster |
| argmin | 3 elements | 615.2 | 99.1 | 6.21× faster |
| Array method: mean | 3 elements | 1,198.2 | 192.9 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 897.5 | 144.2 | 6.22× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,596.4 | 1,377.9 | 6.24× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,383.2 | 381.2 | 6.25× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,033.6 | 4,640.1 | 6.26× faster |
| radians | 1,024 elements | 1,272.7 | 203.1 | 6.27× faster |
| hstack | 3 elements | 823.8 | 131.4 | 6.27× faster |
| argmax | 3 elements | 614.6 | 97.9 | 6.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,676.6 | 744.3 | 6.28× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,335.7 | 688.3 | 6.30× faster |
| isneginf | 1,024 elements | 1,166.8 | 184.5 | 6.32× faster |
| array split | 3 elements | 3,065.3 | 484.2 | 6.33× faster |
| split | 3 elements | 3,402.6 | 536.7 | 6.34× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,035.7 | 163.2 | 6.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,358.9 | 213.9 | 6.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 229.5 | 6.36× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.5 | 268.6 | 6.38× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 958.4 | 150.0 | 6.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 417.0 | 6.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,666.5 | 417.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 417.0 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 334.0 | 6.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,681.8 | 571.0 | 6.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,652.7 | 566.2 | 6.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.8 | 165.9 | 6.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,677.1 | 567.1 | 6.48× faster |
| linspace: dtype=int64 | 512 samples | 3,783.3 | 583.3 | 6.49× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,489.6 | 383.3 | 6.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,521.0 | 542.0 | 6.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,116.7 | 479.2 | 6.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 379.2 | 6.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,542.0 | 542.0 | 6.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 864.7 | 131.2 | 6.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 856.6 | 129.7 | 6.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,256.3 | 792.5 | 6.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 865.1 | 129.9 | 6.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 874.4 | 131.0 | 6.67× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 38,627.1 | 5,766.7 | 6.70× faster |
| dot | 3 elements | 364.1 | 54.3 | 6.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 292.0 | 6.71× faster |
| 3D vector dot product | pre-existing rows | 364.3 | 54.3 | 6.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,022.8 | 742.5 | 6.76× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,642.6 | 242.1 | 6.78× faster |
| 2D vector dot product | pre-existing rows | 363.7 | 53.6 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,579.1 | 379.2 | 6.80× faster |
| diagflat | 32 elements | 2,557.2 | 374.3 | 6.83× faster |
| mean | 1,024 elements | 1,598.6 | 233.3 | 6.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,708.0 | 541.0 | 6.85× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,715.5 | 8,251.5 | 6.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,475.1 | 650.1 | 6.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,023.3 | 729.7 | 6.88× faster |
| ones | 3 elements | 543.7 | 78.4 | 6.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 849.9 | 122.4 | 6.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 835.4 | 120.3 | 6.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,537.4 | 650.1 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.5 | 292.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,560.2 | 650.4 | 7.01× faster |
| fabs | 1,024 elements | 1,293.2 | 184.4 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 291.0 | 7.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,714.8 | 243.8 | 7.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,937.5 | 417.0 | 7.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,152.1 | 304.1 | 7.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 500.0 | 7.08× faster |
| round | 3 elements | 585.9 | 82.4 | 7.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,212.7 | 170.4 | 7.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,562.5 | 500.0 | 7.12× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 625.0 | 7.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 32,491.7 | 4,535.4 | 7.16× faster |
| Arguments: unique options | 512 elements | 20,300.0 | 2,833.4 | 7.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 500.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| unique: return index | 8 elements | 2,614.5 | 362.5 | 7.21× faster |
| 3D vector squared length | pre-existing rows | 382.4 | 53.0 | 7.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 32,618.7 | 4,506.3 | 7.24× faster |
| ones like | 3 elements | 716.4 | 98.9 | 7.24× faster |
| Output reuse: sum | 8 × 3, float64 | 1,102.8 | 151.7 | 7.27× faster |
| Output reuse: all | 512 × 3, float64 | 4,439.4 | 608.2 | 7.30× faster |
| 2D vector squared length | pre-existing rows | 382.5 | 52.3 | 7.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,895.5 | 395.5 | 7.32× faster |
| unique: return index | 512 elements | 13,745.8 | 1,870.8 | 7.35× faster |
| squared length | 3 elements | 390.8 | 53.0 | 7.37× faster |
| isclose | 1,024 elements | 9,860.7 | 1,336.4 | 7.38× faster |
| linspace: dtype=bool | 512 samples | 3,429.2 | 462.5 | 7.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 417.0 | 7.49× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 400.0 | 7.50× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 169,844.6 | 22,640.3 | 7.50× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 32,988.2 | 4,388.3 | 7.52× faster |
| outer | 3 elements | 1,089.8 | 143.2 | 7.61× faster |
| allclose | 1,024 elements | 10,887.3 | 1,424.2 | 7.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 562.4 | 73.4 | 7.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,209.0 | 416.5 | 7.70× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,146.6 | 148.7 | 7.71× faster |
| linspace: dtype=float64 | 8 samples | 2,573.0 | 333.4 | 7.72× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,845.8 | 885.7 | 7.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,164.7 | 150.0 | 7.76× faster |
| cumsum | 3 elements | 858.2 | 110.4 | 7.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 375.0 | 7.78× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 120.9 | 7.86× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,791.5 | 1,500.0 | 7.86× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,784.4 | 4,284.2 | 7.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,477.5 | 187.3 | 7.89× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 798.4 | 100.5 | 7.94× faster |
| isneginf | 3 elements | 821.2 | 103.3 | 7.95× faster |
| outer | 1,024 elements | 8,476.9 | 1,065.1 | 7.96× faster |
| random.uniform | 3 elements | 1,084.5 | 135.2 | 8.02× faster |
| unique: axis=0, return counts | 512 × 2 | 126,702.1 | 15,768.7 | 8.04× faster |
| Arguments: interp period | 8 elements | 5,432.3 | 675.8 | 8.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,979.1 | 2,606.2 | 8.05× faster |
| Output reuse: amax | 8 × 3, float64 | 1,169.7 | 145.1 | 8.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 250.0 | 8.08× faster |
| 3D vector squared distance | pre-existing rows | 625.8 | 77.3 | 8.10× faster |
| Output reuse: round | 8 × 3, float64 | 569.5 | 70.2 | 8.11× faster |
| Output reuse: prod | 8 × 3, float64 | 1,081.3 | 133.0 | 8.13× faster |
| isposinf | 1,024 elements | 1,499.3 | 184.0 | 8.15× faster |
| squared distance | 3 elements | 630.0 | 77.3 | 8.15× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,657.8 | 202.9 | 8.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 333.0 | 8.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,709.0 | 208.0 | 8.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 333.0 | 8.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 872.3 | 105.6 | 8.26× faster |
| var | 1,024 elements | 5,207.3 | 628.1 | 8.29× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 293,852.7 | 35,367.5 | 8.31× faster |
| zeros like | 3 elements | 634.0 | 76.1 | 8.33× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 198,173.1 | 23,768.1 | 8.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 878.3 | 105.2 | 8.35× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,425.0 | 648.0 | 8.37× faster |
| 2D vector squared distance | pre-existing rows | 625.5 | 74.7 | 8.37× faster |
| cumprod | 3 elements | 800.9 | 95.3 | 8.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 500.0 | 8.42× faster |
| std | 1,024 elements | 5,536.6 | 657.2 | 8.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| indices | 2 × 2 | 1,524.9 | 179.5 | 8.50× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 570,722.3 | 66,998.7 | 8.52× faster |
| linspace: endpoint=False | 512 samples | 2,645.9 | 308.3 | 8.58× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,292.0 | 500.0 | 8.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,833.0 | 1,375.0 | 8.61× faster |
| Output reuse: amin | 8 × 3, float64 | 1,167.7 | 135.1 | 8.64× faster |
| Arguments: index memoryview | 8 × 3, float64 | 958.0 | 110.6 | 8.66× faster |
| linspace: dtype=bool | 8 samples | 2,783.4 | 320.8 | 8.68× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 399.7 | 45.8 | 8.73× faster |
| linspace: retstep=True | 512 samples | 2,910.4 | 333.4 | 8.73× faster |
| unique: axis=0, return index | 512 × 2 | 133,570.9 | 15,266.6 | 8.75× faster |
| nansum | 1,024 elements, finite/NaN | 4,154.9 | 474.4 | 8.76× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 400.3 | 45.7 | 8.76× faster |
| diagflat | 3 elements | 2,262.0 | 258.0 | 8.77× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,119.7 | 240.3 | 8.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.2 | 125.0 | 8.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,716.4 | 194.2 | 8.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 334.0 | 8.86× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,152.1 | 15,931.3 | 8.86× faster |
| Output reuse: any | 8 × 3, float64 | 1,106.2 | 124.7 | 8.87× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,258.3 | 141.6 | 8.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 375.0 | 8.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,112.1 | 123.5 | 9.00× faster |
| ptp | 3 elements | 1,350.1 | 149.6 | 9.02× faster |
| Output reuse: any | 512 × 3, float64 | 4,110.3 | 454.3 | 9.05× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.3 | 616.7 | 9.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,152.1 | 2,214.6 | 9.10× faster |
| linspace: endpoint=False | 8 samples | 2,210.4 | 241.7 | 9.15× faster |
| interp.periodic | 3 elements | 5,283.7 | 575.8 | 9.18× faster |
| distance | 3 elements | 952.5 | 103.8 | 9.18× faster |
| linspace: retstep=True | 8 samples | 2,452.1 | 266.7 | 9.19× faster |
| 3D vector distance | pre-existing rows | 956.1 | 103.7 | 9.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.5 | 334.0 | 9.23× faster |
| prod | 3 elements | 849.7 | 92.0 | 9.24× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,292.8 | 137.6 | 9.40× faster |
| any | 3 elements | 1,092.4 | 115.3 | 9.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,099.7 | 115.5 | 9.52× faster |
| 2D vector distance | pre-existing rows | 954.6 | 100.1 | 9.54× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,111.7 | 116.4 | 9.55× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,299.0 | 136.0 | 9.55× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,174.7 | 122.2 | 9.61× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,530.8 | 158.6 | 9.65× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,408.8 | 10,281.5 | 9.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,587.9 | 1,198.1 | 9.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,444.5 | 149.2 | 9.68× faster |
| Array method: all | 3 elements | 665.2 | 68.6 | 9.70× faster |
| Output reuse: logical or | 8 × 3, float64 | 875.8 | 90.3 | 9.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,189.6 | 225.0 | 9.73× faster |
| linspace | 1,024 elements | 3,011.1 | 308.4 | 9.76× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,170.3 | 119.6 | 9.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,271.0 | 334.1 | 9.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,164.6 | 220.9 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,167.0 | 625.0 | 9.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,558.0 | 157.4 | 9.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,208.5 | 625.0 | 9.93× faster |
| Output reuse: take | 8 × 3, float64 | 975.4 | 98.0 | 9.95× faster |
| Output reuse: take | 512 × 3, float64 | 3,867.1 | 388.3 | 9.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,550.9 | 155.2 | 9.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 625.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,291.0 | 625.0 | 10.07× faster |
| isposinf | 3 elements | 1,040.6 | 103.1 | 10.09× faster |
| clip | 3 elements | 1,150.6 | 113.1 | 10.17× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,034.3 | 100.0 | 10.34× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,599.2 | 152.5 | 10.49× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,220.3 | 115.6 | 10.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,604.5 | 625.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,604.5 | 625.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,604.5 | 625.0 | 10.57× faster |
| roll | 1,024 elements | 3,488.5 | 323.3 | 10.79× faster |
| sum | 3 elements | 842.9 | 77.8 | 10.83× faster |
| linalg.norm | 3 elements | 677.9 | 62.3 | 10.88× faster |
| 3D vector length (norm) | pre-existing rows | 679.3 | 62.3 | 10.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,661.3 | 152.0 | 10.93× faster |
| 2D vector length (norm) | pre-existing rows | 678.7 | 62.0 | 10.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,664.7 | 152.0 | 10.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,625.0 | 604.5 | 10.96× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,620.1 | 146.2 | 11.08× faster |
| amax | 3 elements | 821.6 | 73.9 | 11.12× faster |
| amin | 3 elements | 818.3 | 73.0 | 11.21× faster |
| random.randint | 3 elements | 2,171.2 | 192.5 | 11.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,393.8 | 650.0 | 11.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,715.1 | 409.4 | 11.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,022.2 | 87.3 | 11.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 209.0 | 11.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,602.5 | 135.4 | 11.84× faster |
| interp | 1,024 elements | 4,968.5 | 405.7 | 12.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,260.4 | 1,233.4 | 12.37× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,500.0 | 120.9 | 12.41× faster |
| mean | 3 elements | 1,391.1 | 110.7 | 12.57× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,467.7 | 115.8 | 12.67× faster |
| any | 1,024 elements | 1,482.1 | 116.8 | 12.69× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,749.7 | 136.8 | 12.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 459.0 | 12.80× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,930.9 | 150.8 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,895.5 | 458.0 | 12.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,958.0 | 459.0 | 12.98× faster |
| Output reuse: mean | 8 × 3, float64 | 2,004.7 | 153.7 | 13.04× faster |
| determinant | 3 × 3 | 1,492.0 | 113.9 | 13.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 458.0 | 13.10× faster |
| linalg.det | 3 × 3 | 1,471.9 | 112.0 | 13.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 763.9 | 58.1 | 13.15× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,227.7 | 166.7 | 13.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,229.8 | 166.3 | 13.41× faster |
| sum | 128 values, packed bool | 1,220.0 | 90.4 | 13.50× faster |
| Output reuse: clip | 8 × 3, float64 | 1,159.4 | 85.9 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,229.0 | 459.0 | 13.57× faster |
| argwhere | 3 elements | 1,257.4 | 92.2 | 13.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,270.5 | 459.0 | 13.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,270.5 | 458.0 | 13.69× faster |
| Output reuse: var | 8 × 3, float64 | 4,885.2 | 356.8 | 13.69× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,877.1 | 133.3 | 14.08× faster |
| unique: return counts | 8 elements | 4,445.9 | 312.5 | 14.23× faster |
| tile | 3 elements | 1,622.8 | 113.7 | 14.27× faster |
| all | 3 elements | 1,065.5 | 73.9 | 14.42× faster |
| normalize | 3 elements | 1,082.5 | 74.5 | 14.53× faster |
| linspace | 3 elements | 2,309.0 | 158.1 | 14.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,101.7 | 143.9 | 14.61× faster |
| roll | 3 elements | 3,300.7 | 223.7 | 14.76× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,672.3 | 181.0 | 14.76× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,702.1 | 520.8 | 14.79× faster |
| 3D vector normalization | pre-existing rows | 1,103.3 | 74.6 | 14.79× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,026.2 | 136.9 | 14.80× faster |
| Output reuse: std | 8 × 3, float64 | 5,207.9 | 348.2 | 14.96× faster |
| 2D vector normalization | pre-existing rows | 1,107.3 | 73.0 | 15.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,791.5 | 375.0 | 15.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,171.2 | 332.6 | 15.55× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,426.1 | 91.4 | 15.60× faster |
| Arguments: var correction | 8 × 3, float64 | 5,111.0 | 316.5 | 16.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 354.5 | 16.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 334.0 | 16.28× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,831.9 | 417.4 | 16.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,479.0 | 334.0 | 16.40× faster |
| Arguments: unique equal nan | 8 elements | 4,335.9 | 264.1 | 16.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,802.9 | 1,690.0 | 16.45× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,710.8 | 764.6 | 16.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,806.3 | 406.2 | 16.76× faster |
| random.seed | seed value | 1,522.7 | 90.2 | 16.88× faster |
| Arguments: unique options | 8 elements | 7,500.4 | 442.5 | 16.95× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.5 | 292.0 | 16.98× faster |
| nanmax | 3 elements, finite/NaN | 1,529.1 | 89.6 | 17.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,488.0 | 145.7 | 17.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,000.0 | 292.0 | 17.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 989.1 | 57.1 | 17.32× faster |
| nanmin | 3 elements, finite/NaN | 1,529.0 | 88.1 | 17.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,092.9 | 289.0 | 17.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,478.8 | 305.6 | 17.93× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,333.6 | 611.0 | 18.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,414.1 | 289.2 | 18.72× faster |
| Array protocol: contains | 3 int64 elements | 960.4 | 51.1 | 18.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,398.1 | 286.7 | 18.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 292.0 | 18.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,583.0 | 292.0 | 19.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,572.9 | 662.5 | 20.49× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,335.9 | 501.6 | 20.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,279.3 | 102.2 | 22.30× faster |
| nansum | 3 elements, finite/NaN | 2,135.1 | 92.1 | 23.18× faster |
| unique | 3 elements | 3,604.0 | 153.5 | 23.48× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,185.2 | 156.4 | 26.76× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,170.0 | 152.0 | 27.43× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,936.5 | 1,329.1 | 28.54× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,514.9 | 357.9 | 29.38× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,943.7 | 570.8 | 31.44× faster |
| unique: axis=0, return index | 8 × 2 | 12,879.1 | 408.4 | 31.54× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,675.1 | 494.2 | 31.72× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,035.5 | 825.3 | 33.97× faster |
| unique: axis=0, return counts | 8 × 2 | 14,620.9 | 416.7 | 35.09× faster |
| std | 3 elements | 4,742.6 | 124.5 | 38.09× faster |
| isclose | 3 elements | 7,553.9 | 190.8 | 39.59× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,164.7 | 1,369.6 | 44.66× faster |
| var | 3 elements | 4,428.4 | 97.4 | 45.47× faster |
| allclose | 3 elements | 8,525.8 | 123.4 | 69.09× faster |
| cross | 3 elements | 9,636.0 | 80.6 | 119.55× faster |
| 3D vector cross product | pre-existing rows | 9,570.9 | 79.1 | 121.00× faster |
| Array protocol: repr | 3 int64 elements | 10,005.2 | 81.8 | 122.31× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,345.4 | 132.7 | 191.00× faster |
| coplanar | 4 points | 11,719.7 | 49.4 | 237.24× faster |
| coplanar | 1,024 points | 704,963.4 | 1,083.3 | 650.76× faster |
| get vector math | Python setting | — | 41.9 | — |
| set vector math | Python setting | — | 40.8 | — |
| vector math | Python setting | — | 754.8 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
