# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-21 11:05 MST on **fluffy**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2343/2437**
Output reuse at or above 2.0× NumPy: **415/620**
Median nvarray vs NumPy: **2.63× faster** · Average nvarray vs NumPy: **4.10× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,224.6 | 13,555.5 | 6.09× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,189.5 | 12,713.7 | 5.81× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,116.2 | 5,433.5 | 2.57× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,466.6 | 20,379.0 | 2.41× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,166.1 | 21,522.0 | 2.35× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,908.5 | 20,843.5 | 2.34× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 122,622.1 | 281,553.8 | 2.30× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,312.9 | 5,298.0 | 2.29× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,325.0 | 5,256.6 | 2.26× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,208.6 | 4,885.9 | 2.21× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 113,386.9 | 245,271.1 | 2.16× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,635.3 | 18,048.7 | 2.09× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,706.6 | 18,114.6 | 2.08× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 121,492.7 | 248,484.8 | 2.05× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,061.0 | 4,143.3 | 2.01× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,983.2 | 3,962.7 | 2.00× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 114,229.2 | 226,821.6 | 1.99× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 111,905.9 | 218,973.8 | 1.96× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 100,565.1 | 195,767.5 | 1.95× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 101,800.6 | 197,860.8 | 1.94× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 108,206.5 | 209,348.4 | 1.93× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 107,323.6 | 207,212.8 | 1.93× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 113,002.4 | 217,469.1 | 1.92× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 106,412.4 | 191,958.1 | 1.80× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 568.8 | 1,017.6 | 1.79× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 544.5 | 968.4 | 1.78× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 579.7 | 1,028.9 | 1.77× slower |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 415.0 | 726.5 | 1.75× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 106,161.4 | 179,202.4 | 1.69× slower |
| add **NumPy wins** | 1,024 elements | 427.6 | 697.9 | 1.63× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,049.7 | 3,305.0 | 1.61× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,216.0 | 3,570.2 | 1.61× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,140.7 | 3,418.2 | 1.60× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,085.2 | 3,315.0 | 1.59× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,955.7 | 3,095.2 | 1.58× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,943.8 | 3,058.5 | 1.57× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,011.0 | 3,157.7 | 1.57× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,062.9 | 3,189.8 | 1.55× slower |
| multiply **NumPy wins** | 1,024 elements | 433.3 | 665.7 | 1.54× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,027.2 | 2,999.5 | 1.48× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,053.5 | 3,029.7 | 1.48× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,854.2 | 8,568.0 | 1.46× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 536.3 | 782.4 | 1.46× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,093.0 | 3,034.8 | 1.45× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,109.4 | 3,041.8 | 1.44× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,055.5 | 2,955.2 | 1.44× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 530.1 | 758.6 | 1.43× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 682.0 | 966.4 | 1.42× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,101.6 | 2,975.4 | 1.42× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 9,246.0 | 12,566.0 | 1.36× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,078.9 | 2,814.1 | 1.35× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,696.0 | 4,953.9 | 1.34× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 242,005.9 | 322,454.9 | 1.33× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,353.9 | 2,925.0 | 1.24× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,486.3 | 3,082.0 | 1.24× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,351.2 | 2,884.4 | 1.23× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 4,187.5 | 5,115.5 | 1.22× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 669.9 | 808.6 | 1.21× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 680.1 | 810.9 | 1.19× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.1 | 2,742.6 | 1.17× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 662.1 | 772.3 | 1.17× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,484.4 | 2,884.4 | 1.16× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,794.1 | 2,066.4 | 1.15× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 198,744.7 | 228,268.4 | 1.15× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 618.0 | 709.4 | 1.15× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,701.9 | 1,939.8 | 1.14× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 624.2 | 709.4 | 1.14× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 15,402.3 | 17,459.2 | 1.13× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.4 | 2,609.8 | 1.12× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 627.0 | 692.6 | 1.10× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,827.1 | 11,950.1 | 1.10× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 631.2 | 691.0 | 1.09× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,943.3 | 11,900.9 | 1.09× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 275,170.4 | 293,720.4 | 1.07× slower |
| zeros **NumPy wins** | 1,024 elements | 191.3 | 202.3 | 1.06× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,614.5 | 9,100.4 | 1.06× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,355.2 | 3,534.2 | 1.05× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,675.2 | 3,865.2 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.7 | 55.6 | 1.04× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,440.5 | 8,708.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 70.7 | 72.7 | 1.03× slower |
| minimum **NumPy wins** | 1,024 elements | 431.4 | 443.6 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 71.7 | 73.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 72.0 | 73.5 | 1.02× slower |
| vecdot **NumPy wins** | 1,024 elements | 856.7 | 873.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 72.5 | 73.8 | 1.02× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,305.5 | 11,463.7 | 1.01× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,154.1 | 5,205.8 | 1.01× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,226.0 | 1,236.6 | 1.01× slower |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,347.7 | 7,384.2 | 1.00× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,113.7 | 5,132.8 | 1.00× slower |
| arccos **NumPy wins** | 1,024 elements | 4,277.5 | 4,292.5 | 1.00× slower |
| maximum **NumPy wins** | 1,024 elements | 440.6 | 440.7 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.7 | 53.7 | same speed |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,928.0 | 5,925.0 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,594.5 | 10,528.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,450.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,900.0 | 1.01× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 11,846.9 | 11,673.8 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,200.0 | 1.02× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,921.3 | 5,824.1 | 1.02× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,336.2 | 12,128.2 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 14,500.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 18,700.0 | 1.02× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,940.2 | 5,829.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,950.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,881.8 | 8,690.5 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,550.0 | 11,300.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,968.5 | 7,776.5 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,100.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,350.0 | 12,050.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,550.0 | 9,300.0 | 1.03× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,940.0 | 8,704.7 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,194.5 | 6,015.7 | 1.03× faster |
| arcsinh | 1,024 elements | 6,913.5 | 6,712.0 | 1.03× faster |
| sinh | 1,024 elements | 6,443.0 | 6,254.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,100.0 | 1.03× faster |
| Array method: tolist | 3 elements | 129.4 | 125.5 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,833.5 | 5,648.7 | 1.03× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,874.5 | 5,686.7 | 1.03× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,560.9 | 8,277.3 | 1.03× faster |
| log10 | 1,024 elements | 5,280.8 | 5,105.3 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,065.5 | 3,925.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,971.2 | 9,624.2 | 1.04× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,386.9 | 6,162.2 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,400.1 | 6,166.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,585.7 | 83,400.2 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,736.0 | 8,407.6 | 1.04× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,758.2 | 8,428.9 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,958.5 | 4,770.2 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 211.8 | 203.3 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,161.7 | 10,712.7 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,895.2 | 8,536.7 | 1.04× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,245.7 | 8,867.6 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,632.7 | 69,658.4 | 1.04× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,573.8 | 8,222.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,745.7 | 5,508.7 | 1.04× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 11,544.5 | 11,055.1 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,388.4 | 6,115.5 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,379.7 | 6,100.2 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| log1p | 1,024 elements | 5,000.0 | 4,780.3 | 1.05× faster |
| arctan | 1,024 elements | 3,422.3 | 3,269.8 | 1.05× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,521.1 | 6,230.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,465.0 | 15,728.0 | 1.05× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,431.6 | 6,143.5 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,853.7 | 5,591.0 | 1.05× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 12,086.7 | 11,541.4 | 1.05× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,469.7 | 6,176.2 | 1.05× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,841.5 | 6,526.7 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,250.0 | 1.05× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,130.5 | 8,699.2 | 1.05× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,435.7 | 6,129.6 | 1.05× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,853.1 | 5,569.7 | 1.05× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,793.3 | 5,509.4 | 1.05× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 2,176.5 | 2,069.5 | 1.05× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,945.9 | 5,653.2 | 1.05× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,067.6 | 8,612.9 | 1.05× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,432.2 | 6,102.8 | 1.05× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,388.8 | 8,889.9 | 1.06× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,789.2 | 6,427.2 | 1.06× faster |
| tan | 1,024 elements | 4,384.8 | 4,150.2 | 1.06× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,019.1 | 8,528.5 | 1.06× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 11,216.4 | 10,604.3 | 1.06× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,990.7 | 8,499.7 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,250.0 | 1.06× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,482.4 | 6,128.2 | 1.06× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,852.7 | 5,517.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 860.0 | 810.0 | 1.06× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 860.0 | 810.0 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,067.2 | 5,712.7 | 1.06× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,871.0 | 5,525.5 | 1.06× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 9,177.3 | 8,631.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| divide | 1,024 elements | 455.9 | 428.3 | 1.06× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,960.3 | 8,409.9 | 1.07× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,783.8 | 8,229.8 | 1.07× faster |
| cos | 1,024 elements | 4,277.5 | 4,000.7 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,699.3 | 3,449.2 | 1.07× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,812.2 | 3,540.8 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 11,422.3 | 10,607.8 | 1.08× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,064.9 | 5,630.2 | 1.08× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,590.7 | 6,084.1 | 1.08× faster |
| expm1 | 1,024 elements | 3,979.5 | 3,671.8 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,401.2 | 10,519.1 | 1.08× faster |
| pow | 1,024 elements | 6,797.6 | 6,228.8 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,901.2 | 66,728.7 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 2,360.0 | 2,160.0 | 1.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,200.0 | 14,800.0 | 1.09× faster |
| true divide | 1,024 elements | 453.0 | 413.8 | 1.09× faster |
| minimum | 512 × 1, float64 | 408.5 | 372.2 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.1 | 88.4 | 1.10× faster |
| sin | 1,024 elements | 4,115.3 | 3,746.5 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 111.0 | 100.5 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,006.2 | 54,114.4 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 705.2 | 634.3 | 1.11× faster |
| Array method: transpose | 3 elements | 186.5 | 166.7 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: max | 1,024 elements | 481.2 | 427.6 | 1.13× faster |
| Array method: min | 1,024 elements | 500.8 | 444.7 | 1.13× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,117.2 | 8,088.3 | 1.13× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,013.3 | 7,993.0 | 1.13× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,116.8 | 8,081.6 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.5 | 201.0 | 1.13× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,137.1 | 8,037.1 | 1.14× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,187.9 | 8,077.3 | 1.14× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,774.2 | 7,698.8 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,983.8 | 14,740.9 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| power | 1,024 elements | 6,816.8 | 5,898.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,054.3 | 16,411.8 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,273.8 | 7,941.4 | 1.17× faster |
| Array method: reshape | 1,024 elements | 169.1 | 144.8 | 1.17× faster |
| Output reuse: cumsum **Below 2.0×** | 512 × 32, float64, transposed, axis 0 | 94,425.5 | 80,687.3 | 1.17× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,302.0 | 7,936.3 | 1.17× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,993.7 | 16,172.7 | 1.17× faster |
| Array method: transpose | 1,024 elements | 192.3 | 163.7 | 1.17× faster |
| sqrt | 1,024 elements | 579.8 | 493.5 | 1.17× faster |
| logical and | 1,024 elements | 751.5 | 638.9 | 1.18× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,394.9 | 7,987.1 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 270.8 | 229.7 | 1.18× faster |
| bincount | 1,024 elements | 1,266.3 | 1,073.5 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.3 | 117.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 4,000.0 | 1.19× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,548.3 | 11,381.1 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 412.0 | 344.5 | 1.20× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,845.3 | 8,225.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 732.0 | 609.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 119.5 | 99.0 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,527.0 | 4,576.5 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,850.0 | 1.21× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,519.5 | 8,697.2 | 1.21× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,685.8 | 11,305.8 | 1.21× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| fmin | 1,024 elements | 477.2 | 392.8 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,809.8 | 2,307.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,321.1 | 1,900.8 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,448.9 | 1,186.4 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| fmax | 1,024 elements | 479.8 | 392.5 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 9,300.0 | 1.23× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 394.2 | 321.5 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,200.0 | 1.23× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 7,500.0 | 6,110.0 | 1.23× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,622.7 | 7,832.0 | 1.23× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,450.0 | 9,300.0 | 1.23× faster |
| right shift | 1,024 elements | 548.2 | 444.7 | 1.23× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 342.7 | 277.3 | 1.24× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.2 | 289.7 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,676.6 | 2,159.8 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 9,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,599.5 | 8,500.0 | 1.25× faster |
| log2 | 1,024 elements | 3,691.8 | 2,953.7 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,750.0 | 8,600.0 | 1.25× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,979.0 | 3,983.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,550.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,100.0 | 9,600.0 | 1.26× faster |
| fmin.different | 1,024 elements | 459.0 | 364.0 | 1.26× faster |
| log | 1,024 elements | 3,626.0 | 2,868.0 | 1.26× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,614.2 | 4,437.7 | 1.27× faster |
| random.rand | 1,024 elements | 3,739.7 | 2,955.8 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,350.0 | 1.27× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 386.0 | 305.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 113.3 | 89.4 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,583.0 | 4,396.2 | 1.27× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 392.5 | 308.5 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 25,785.0 | 20,160.0 | 1.28× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,545.5 | 5,116.2 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,795.0 | 20,130.0 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,300.0 | 1.28× faster |
| Array method: ravel | 3 elements | 114.3 | 89.1 | 1.28× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,290.0 | 1,005.0 | 1.28× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 395.5 | 308.0 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 397.5 | 308.5 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,148.4 | 1,664.4 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 394.2 | 305.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| operator.right shift | 1,024 elements | 575.1 | 442.2 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 127.0 | 97.5 | 1.30× faster |
| unique | 1,024 elements | 8,489.6 | 6,491.3 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 26,480.0 | 20,140.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 9,200.0 | 1.32× faster |
| sqrt out **Below 2.0×** | 512 elements | 500.0 | 380.0 | 1.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.0 | 20,095.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| Column-major output: add | 16 × 8, float64, transposed | 374.5 | 283.5 | 1.32× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,854.5 | 3,674.2 | 1.32× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 356.7 | 269.8 | 1.32× faster |
| Array method: reshape | 3 elements | 166.4 | 125.3 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,354.5 | 1,011.3 | 1.34× faster |
| trunc | 1,024 elements | 419.7 | 313.3 | 1.34× faster |
| isnan | 1,024 elements | 390.3 | 290.8 | 1.34× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 7,700.0 | 1.35× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,976.6 | 6,646.1 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,474.2 | 1,831.2 | 1.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 7,400.0 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,299.9 | 20,160.0 | 1.35× faster |
| exp | 1,024 elements | 3,224.5 | 2,380.0 | 1.35× faster |
| hypot | 1,024 elements | 4,266.2 | 3,147.5 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 9,000.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 373.3 | 275.0 | 1.36× faster |
| mean method: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 27,385.0 | 20,170.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,668.5 | 4,902.7 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.0 | 9,000.0 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 9,250.0 | 1.36× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,576.5 | 3,359.5 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,600.0 | 7,750.0 | 1.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 7,400.0 | 1.37× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,308.2 | 6,782.8 | 1.37× faster |
| ptp | 1,024 elements | 1,679.7 | 1,222.2 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,993.1 | 3,627.9 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,487.1 | 1,803.9 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,409.3 | 8,982.3 | 1.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,693.4 | 1,221.1 | 1.39× faster |
| ceil | 1,024 elements | 375.8 | 270.9 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,250.5 | 898.8 | 1.39× faster |
| abs | 1,024 elements | 363.4 | 260.9 | 1.39× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 592,414.8 | 424,807.6 | 1.39× faster |
| negative | 1,024 elements | 386.0 | 276.5 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 8,300.0 | 1.40× faster |
| square | 1,024 elements | 416.8 | 296.3 | 1.41× faster |
| count nonzero | 1,024 elements | 511.0 | 363.0 | 1.41× faster |
| absolute | 1,024 elements | 368.6 | 261.8 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 7,950.0 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 8,000.0 | 1.41× faster |
| floor | 1,024 elements | 383.9 | 271.6 | 1.41× faster |
| isinf | 1,024 elements | 391.2 | 276.3 | 1.42× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,905.0 | 6,280.5 | 1.42× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 334.5 | 235.8 | 1.42× faster |
| random.seed | seed value | 1,391.3 | 978.5 | 1.42× faster |
| mean function: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 28,660.0 | 20,140.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 7,800.0 | 1.42× faster |
| integer negative | 1,024 elements, int64 | 399.6 | 280.2 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| logical xor | 1,024 elements | 852.3 | 596.0 | 1.43× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,984.1 | 3,478.9 | 1.43× faster |
| empty | 1,024 elements | 150.9 | 104.8 | 1.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,105.0 | 20,120.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,939.8 | 2,020.7 | 1.45× faster |
| operator.divmod | 1,024 elements | 1,907.2 | 1,306.9 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,923.0 | 2,000.8 | 1.46× faster |
| nvarray | 1,024 elements | 202.5 | 138.6 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,191.5 | 813.9 | 1.46× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,127.7 | 1,452.7 | 1.46× faster |
| integer operator.negative | 1,024 elements, int64 | 399.5 | 272.5 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,265.0 | 1,540.0 | 1.47× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 341.2 | 231.8 | 1.47× faster |
| nvarray | 3 elements | 129.4 | 87.8 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,833.2 | 1,239.1 | 1.48× faster |
| empty | 3 elements | 123.4 | 83.3 | 1.48× faster |
| pow | 3 elements | 257.2 | 173.3 | 1.48× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,869.7 | 3,948.5 | 1.49× faster |
| rint | 1,024 elements | 413.5 | 277.5 | 1.49× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 912.7 | 610.7 | 1.49× faster |
| subtract | 1,024 elements | 429.2 | 287.1 | 1.49× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,738.7 | 3,834.0 | 1.50× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 336.2 | 224.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 892.0 | 594.0 | 1.50× faster |
| float64 | scalar 1,024 | 123.7 | 82.3 | 1.50× faster |
| power | 3 elements | 261.4 | 173.9 | 1.50× faster |
| integer mod | 1,024 elements, int64 | 1,626.7 | 1,077.3 | 1.51× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 8,070.7 | 5,341.2 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| divmod | 1,024 elements | 5,297.9 | 3,497.8 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,854.7 | 3,842.7 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,893.0 | 1,241.3 | 1.53× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.3 | 213.3 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,669.1 | 1,093.4 | 1.53× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.2 | 220.3 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,037.1 | 1,329.7 | 1.53× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 354.3 | 231.0 | 1.53× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,968.2 | 3,238.2 | 1.53× faster |
| sign | 1,024 elements | 700.7 | 454.9 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,900.0 | 1.55× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.0 | 206.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,670.3 | 1,075.0 | 1.55× faster |
| left shift | 1,024 elements | 505.6 | 325.4 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 411.8 | 264.5 | 1.56× faster |
| operator.floordiv | 1,024 elements | 1,269.7 | 814.9 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,724.5 | 1,104.7 | 1.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 8,000.0 | 1.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.7 | 140.6 | 1.56× faster |
| zeros | 3 elements | 129.1 | 82.4 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 6,700.0 | 1.57× faster |
| sum method: axis=(0,2), dtype=float64, out **Below 2.0×** | 8 × 4 × 3, float64 | 1,050.0 | 670.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,750.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| random.uniform | 1,024 elements | 4,736.5 | 3,012.0 | 1.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 8,200.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,800.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,203.0 | 1,399.0 | 1.57× faster |
| Output reuse: bitwise and **Below 2.0×** | 512 × 3, int64 | 746.7 | 474.0 | 1.58× faster |
| integer remainder | 1,024 elements, int64 | 1,702.3 | 1,077.4 | 1.58× faster |
| Output reuse: bitwise or **Below 2.0×** | 512 × 3, int64 | 748.5 | 473.2 | 1.58× faster |
| logical not | 1,024 elements | 699.9 | 442.2 | 1.58× faster |
| integer add | 1,024 elements, int64 | 465.0 | 293.5 | 1.58× faster |
| Output reuse: vecdot **Below 2.0×** | 512 × 3, float64 | 2,768.2 | 1,746.5 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,440.6 | 2,799.6 | 1.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 289.7 | 181.8 | 1.59× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,659.4 | 1,667.2 | 1.60× faster |
| less equal | 1,024 elements | 403.6 | 252.9 | 1.60× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,518.5 | 950.0 | 1.60× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 494.0 | 309.0 | 1.60× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 763.5 | 477.5 | 1.60× faster |
| add | 3 elements | 243.7 | 152.4 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 753.2 | 469.2 | 1.61× faster |
| round.decimals | 1,024 elements | 2,262.0 | 1,408.7 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 292.3 | 181.7 | 1.61× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 900.0 | 1.61× faster |
| subtract | 3 elements | 241.8 | 149.5 | 1.62× faster |
| multiply | 3 elements | 242.4 | 149.5 | 1.62× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 759.0 | 467.0 | 1.63× faster |
| Column-major output: square | 16 × 8, float64, transposed | 328.0 | 201.7 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 7,000.0 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 396.4 | 243.2 | 1.63× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 650.0 | 1.63× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 759.0 | 465.0 | 1.63× faster |
| invert | 1,024 elements | 452.2 | 276.6 | 1.63× faster |
| Array method: astype | 1,024 elements | 460.3 | 281.3 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 330.4 | 201.8 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 6,900.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,250.0 | 3,200.0 | 1.64× faster |
| integer less | 1,024 elements, int64 | 398.2 | 242.7 | 1.64× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.2 | 240.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| remainder | 1,024 elements | 5,079.2 | 3,074.8 | 1.65× faster |
| mod | 1,024 elements | 4,913.3 | 2,974.2 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 6,900.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 6,900.0 | 1.65× faster |
| less | 1,024 elements | 403.3 | 243.6 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,050.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,650.0 | 2,200.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,636.7 | 2,794.5 | 1.66× faster |
| iterable | 1,024 elements | 113.7 | 68.5 | 1.66× faster |
| iterable | 3 elements | 114.2 | 68.8 | 1.66× faster |
| integer abs | 1,024 elements, int64 | 456.0 | 274.4 | 1.66× faster |
| bitwise invert | 1,024 elements | 461.3 | 277.5 | 1.66× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 351.5 | 211.3 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 2,150.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,150.0 | 7,850.0 | 1.68× faster |
| bitwise not | 1,024 elements | 443.2 | 264.3 | 1.68× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,779.7 | 2,850.2 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| isfinite | 1,024 elements | 381.2 | 226.5 | 1.68× faster |
| integer equal | 1,024 elements, int64 | 396.7 | 234.9 | 1.69× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 344.2 | 203.8 | 1.69× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 273.3 | 161.8 | 1.69× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,765.0 | 2,220.0 | 1.70× faster |
| floor divide | 1,024 elements | 5,010.0 | 2,952.0 | 1.70× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 377.0 | 221.9 | 1.70× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 359.5 | 211.5 | 1.70× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,995.0 | 1,760.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,773.4 | 1,626.6 | 1.71× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 323.0 | 189.2 | 1.71× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 709.8 | 414.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 458.1 | 267.2 | 1.71× faster |
| integer operator.add | 1,024 elements, int64 | 496.1 | 289.0 | 1.72× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.4 | 233.2 | 1.72× faster |
| integer greater | 1,024 elements, int64 | 402.5 | 234.2 | 1.72× faster |
| Array method: copy | 1,024 elements | 325.6 | 189.3 | 1.72× faster |
| integer greater equal | 1,024 elements, int64 | 401.0 | 232.9 | 1.72× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 406.3 | 235.8 | 1.72× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,242.2 | 1,301.0 | 1.72× faster |
| greater equal | 1,024 elements | 424.7 | 246.3 | 1.72× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 314.2 | 182.2 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,891.0 | 1,674.6 | 1.73× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,499.6 | 1,446.5 | 1.73× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 10,989.0 | 6,331.0 | 1.74× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 368.5 | 212.3 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,157.4 | 1,817.6 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,116.8 | 1,793.4 | 1.74× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 420.0 | 1.74× faster |
| operator.left shift | 1,024 elements | 532.3 | 306.2 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 616.1 | 354.4 | 1.74× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 595.0 | 342.0 | 1.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 657.4 | 377.3 | 1.74× faster |
| greater | 1,024 elements | 409.3 | 234.9 | 1.74× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 360.0 | 206.5 | 1.74× faster |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 1,144.7 | 654.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,200.0 | 1.75× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 599.3 | 342.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,050.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,510.5 | 1,428.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 988.7 | 561.7 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,071.5 | 1,744.5 | 1.76× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 11,188.0 | 6,353.7 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 748.8 | 424.8 | 1.76× faster |
| integer operator.invert | 1,024 elements, int64 | 460.8 | 261.4 | 1.76× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 357.2 | 202.5 | 1.76× faster |
| fmin | 3 elements | 271.8 | 153.8 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 455.2 | 257.4 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 194.0 | 109.7 | 1.77× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 611.0 | 345.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 364.0 | 205.3 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,907.8 | 1,639.8 | 1.77× faster |
| arcsinh | 3 elements | 254.7 | 143.5 | 1.77× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.5 | 174.3 | 1.78× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,264.1 | 1,274.2 | 1.78× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 295.0 | 165.5 | 1.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 700.0 | 1.79× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 326.8 | 182.7 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 345.3 | 192.8 | 1.79× faster |
| fmax | 3 elements | 272.3 | 152.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 6,750.0 | 1.79× faster |
| equal | 1,024 elements | 421.1 | 234.7 | 1.79× faster |
| sinh | 3 elements | 253.0 | 141.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 2,200.0 | 1.80× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 312.5 | 173.8 | 1.80× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 308.5 | 171.5 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,022.3 | 2,784.4 | 1.80× faster |
| integer operator.absolute | 1,024 elements, int64 | 470.4 | 260.7 | 1.80× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 317.3 | 175.8 | 1.80× faster |
| Array method: copy | 3 elements | 173.1 | 95.6 | 1.81× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 344.7 | 190.2 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,137.5 | 1,730.5 | 1.81× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 366.5 | 202.0 | 1.81× faster |
| signbit | 1,024 elements | 363.5 | 200.2 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 925.0 | 509.4 | 1.82× faster |
| take | 1,024 elements | 1,390.0 | 765.0 | 1.82× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 327.2 | 180.0 | 1.82× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 344.5 | 189.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 4,000.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 701.2 | 383.6 | 1.83× faster |
| integer operator.less equal | 1,024 elements, int64 | 437.2 | 239.1 | 1.83× faster |
| integer operator.less | 1,024 elements, int64 | 419.7 | 229.5 | 1.83× faster |
| square | 3 elements | 242.0 | 132.2 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 347.8 | 189.7 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 434.7 | 236.9 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 6,700.0 | 1.84× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 350.0 | 190.5 | 1.84× faster |
| Column-major output: add | 16 × 8, int64, transposed | 354.5 | 192.8 | 1.84× faster |
| integer operator.equal | 1,024 elements, int64 | 420.9 | 228.9 | 1.84× faster |
| frombuffer.writable | 3 elements | 191.0 | 103.8 | 1.84× faster |
| expm1 | 3 elements | 242.2 | 131.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| integer operator.greater | 1,024 elements, int64 | 422.2 | 228.9 | 1.84× faster |
| log10 | 3 elements | 248.0 | 134.3 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 6,600.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 6,700.0 | 1.85× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 378.7 | 204.5 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,639.8 | 885.5 | 1.85× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 357.5 | 192.8 | 1.85× faster |
| Output reuse: bitwise and **Below 2.0×** | 8 × 3, int64 | 399.2 | 215.2 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 8,300.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 297.5 | 160.0 | 1.86× faster |
| arcsin | 3 elements | 246.0 | 132.3 | 1.86× faster |
| Column-major output: less | 16 × 8, float64, transposed | 353.5 | 190.0 | 1.86× faster |
| sin out **Below 2.0×** | 8 elements | 335.0 | 180.0 | 1.86× faster |
| signbit | 3 elements | 237.0 | 127.3 | 1.86× faster |
| bitwise and | 1,024 elements | 504.9 | 270.9 | 1.86× faster |
| Output reuse: bitwise or **Below 2.0×** | 8 × 3, int64 | 426.0 | 228.5 | 1.86× faster |
| integer operator.greater equal | 1,024 elements, int64 | 426.6 | 228.8 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 8,600.0 | 1.87× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 364.5 | 194.5 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| concatenate | 1,024 elements | 777.2 | 414.5 | 1.88× faster |
| true divide | 3 elements | 236.5 | 126.1 | 1.88× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 379.2 | 202.0 | 1.88× faster |
| arctan | 3 elements | 244.5 | 130.2 | 1.88× faster |
| log1p | 3 elements | 251.0 | 133.5 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 667.2 | 354.7 | 1.88× faster |
| divide | 3 elements | 238.7 | 126.8 | 1.88× faster |
| exp | 3 elements | 239.7 | 127.0 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 438.0 | 232.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,552.3 | 821.9 | 1.89× faster |
| integer not equal | 1,024 elements, int64 | 440.1 | 233.0 | 1.89× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,697.9 | 1,427.9 | 1.89× faster |
| integer operator.subtract | 1,024 elements, int64 | 513.7 | 271.8 | 1.89× faster |
| Array method: flatten | 3 elements | 184.1 | 97.4 | 1.89× faster |
| not equal | 1,024 elements | 443.4 | 234.4 | 1.89× faster |
| radians | 3 elements | 214.0 | 113.1 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 8,350.0 | 1.89× faster |
| isinf | 3 elements | 244.5 | 129.2 | 1.89× faster |
| copysign | 1,024 elements | 735.0 | 388.3 | 1.89× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 301.2 | 159.0 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 8 × 3, int64 | 428.2 | 226.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| log | 3 elements | 245.2 | 129.0 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 341.5 | 179.5 | 1.90× faster |
| deg2rad | 3 elements | 215.4 | 113.1 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,009.0 | 1,054.7 | 1.90× faster |
| bitwise xor | 1,024 elements | 495.5 | 259.7 | 1.91× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 344.8 | 180.5 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 363.5 | 190.2 | 1.91× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 295.5 | 154.5 | 1.91× faster |
| log2 | 3 elements | 243.0 | 127.0 | 1.91× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.8 | 331.7 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 670.3 | 350.0 | 1.92× faster |
| isfinite | 3 elements | 245.2 | 128.0 | 1.92× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,066.8 | 1,078.9 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 364.0 | 190.0 | 1.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 435.9 | 227.3 | 1.92× faster |
| rad2deg | 3 elements | 217.5 | 113.3 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 719.9 | 375.0 | 1.92× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 572.3 | 298.0 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 278.3 | 144.9 | 1.92× faster |
| operator.xor | 1,024 elements | 480.4 | 250.1 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,150.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,150.0 | 1.92× faster |
| integer divide | 1,024 elements, int64 | 1,208.9 | 628.8 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 278.8 | 145.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.0 | 146.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,568.4 | 814.8 | 1.92× faster |
| isnan | 3 elements | 250.3 | 130.0 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 8,100.0 | 1.93× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 543.8 | 282.0 | 1.93× faster |
| 3D vector addition | pre-existing rows | 290.5 | 150.6 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,825.8 | 946.1 | 1.93× faster |
| concatenate | 3 elements | 410.0 | 212.0 | 1.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 659.0 | 340.6 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,100.0 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 665.3 | 343.5 | 1.94× faster |
| sqrt out **Below 2.0×** | 8 elements | 310.0 | 160.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,904.7 | 982.8 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,219.5 | 629.1 | 1.94× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 2,283.2 | 1,177.0 | 1.94× faster |
| Arguments: empty like shape | 8 × 3, float64 | 292.0 | 150.5 | 1.94× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,405.9 | 1,238.3 | 1.94× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 281.6 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,973.0 | 1,012.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,825.8 | 935.9 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 205.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,150.0 | 5,200.0 | 1.95× faster |
| unique: return counts | 512 elements | 7,320.0 | 3,744.9 | 1.95× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 269.5 | 137.8 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 680.9 | 347.7 | 1.96× faster |
| 2D vector addition | pre-existing rows | 279.4 | 142.6 | 1.96× faster |
| empty like | 3 elements | 221.5 | 113.0 | 1.96× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 255.3 | 130.2 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.2 | 144.4 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,515.0 | 772.4 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 246.5 | 125.3 | 1.97× faster |
| Output reuse: bitwise xor **Below 2.0×** | 512 × 3, int64 | 927.5 | 470.5 | 1.97× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 540.6 | 274.2 | 1.97× faster |
| floor divide | 3 elements | 253.0 | 127.8 | 1.98× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 546.1 | 275.8 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,050.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,075.8 | 2,561.7 | 1.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 671.1 | 338.3 | 1.98× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 437.1 | 220.3 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,571.5 | 791.4 | 1.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,155.5 | 1,588.3 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,596.1 | 1,302.3 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 312.0 | 156.5 | 1.99× faster |
| degrees | 3 elements | 227.2 | 113.9 | 1.99× faster |
| bitwise or | 1,024 elements | 512.1 | 256.7 | 1.99× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 347.8 | 174.2 | 2.00× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 367.5 | 184.0 | 2.00× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,999.2 | 1,000.8 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.3 | 187.3 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,487.2 | 743.8 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 354.7 | 177.3 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 662.5 | 330.5 | 2.00× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 363.2 | 181.0 | 2.01× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 347.2 | 173.0 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 508.6 | 253.3 | 2.01× faster |
| fmin.different | 3 elements | 247.7 | 123.3 | 2.01× faster |
| Output reuse: signbit | 512 × 3, float64 | 362.2 | 180.2 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,455.5 | 1,221.5 | 2.01× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 542.2 | 269.5 | 2.01× faster |
| Arguments: tobytes order | 8 × 3, float64 | 243.5 | 121.0 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,960.9 | 974.2 | 2.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,257.2 | 624.4 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 503.0 | 249.8 | 2.01× faster |
| column stack | 1,024 elements | 1,781.2 | 884.0 | 2.01× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.3 | 285.9 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,570.4 | 777.2 | 2.02× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 544.9 | 269.5 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 421.1 | 208.2 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 272.3 | 2.02× faster |
| integer add | 3 elements, int64 | 246.4 | 121.7 | 2.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,795.0 | 14,220.0 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 356.2 | 175.8 | 2.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,528.7 | 1,247.8 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 677.7 | 334.4 | 2.03× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 351.7 | 173.5 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,754.7 | 865.6 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,700.0 | 2.03× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 368.5 | 181.5 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,187.1 | 1,566.4 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,313.3 | 2,611.3 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 919.5 | 451.6 | 2.04× faster |
| integer operator.not equal | 1,024 elements, int64 | 467.0 | 228.9 | 2.04× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 552.3 | 270.7 | 2.04× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,310.6 | 1,131.9 | 2.04× faster |
| empty like | 1,024 elements | 245.5 | 120.2 | 2.04× faster |
| normalize | 1,024 elements | 1,848.1 | 903.5 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 920.5 | 449.5 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 340.0 | 166.0 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.4 | 224.2 | 2.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 268.8 | 2.05× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 576.6 | 281.3 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,280.0 | 3,550.0 | 2.05× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 456.7 | 222.5 | 2.05× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 247.5 | 120.5 | 2.05× faster |
| cos | 3 elements | 219.2 | 106.7 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,675.8 | 813.3 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 516.3 | 250.5 | 2.06× faster |
| arctan2 | 3 elements | 270.9 | 131.4 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,274.2 | 1,102.3 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 935.0 | 453.0 | 2.06× faster |
| operator.divmod | 3 elements | 560.2 | 271.3 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,953.5 | 945.3 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,061.7 | 997.3 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 520.4 | 251.6 | 2.07× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,177.0 | 1,050.3 | 2.07× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,639.5 | 7,545.3 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,257.0 | 1,085.9 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 522.5 | 251.0 | 2.08× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,646.3 | 789.2 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,077.7 | 994.5 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,081.6 | 996.1 | 2.09× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 392.5 | 187.8 | 2.09× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 760.2 | 363.7 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| linalg.norm | 1,024 elements | 1,238.3 | 591.2 | 2.09× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 758.6 | 362.1 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,840.2 | 1,355.5 | 2.10× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 438.2 | 208.7 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,678.1 | 798.0 | 2.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 698.4 | 332.0 | 2.10× faster |
| sin | 3 elements | 225.3 | 107.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 832.8 | 395.3 | 2.11× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,632.7 | 5,520.2 | 2.11× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 500.8 | 237.5 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 785.2 | 372.3 | 2.11× faster |
| integer negative | 3 elements, int64 | 216.2 | 102.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 705.5 | 334.4 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,861.7 | 1,355.5 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 531.3 | 251.5 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,550.0 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 531.7 | 251.5 | 2.11× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,458.0 | 7,781.5 | 2.12× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 528.8 | 250.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 714.5 | 337.5 | 2.12× faster |
| integer remainder | 3 elements, int64 | 252.6 | 119.3 | 2.12× faster |
| Output reuse: power | 8 × 3, float64 | 499.0 | 235.3 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 493.5 | 232.5 | 2.12× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,325.0 | 7,211.9 | 2.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 630.2 | 296.5 | 2.13× faster |
| bitwise invert | 3 elements | 214.9 | 101.1 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 328.5 | 154.5 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,359.8 | 1,108.6 | 2.13× faster |
| fabs | 3 elements | 236.3 | 111.0 | 2.13× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,655.3 | 7,351.2 | 2.13× faster |
| size | 3 elements | 199.8 | 93.7 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 671.5 | 314.8 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 690.6 | 323.4 | 2.14× faster |
| isscalar | 3 elements | 535.0 | 250.5 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| where | 1,024 elements | 1,053.4 | 492.5 | 2.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,489.9 | 14,240.0 | 2.14× faster |
| ceil | 3 elements | 221.7 | 103.4 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 673.8 | 314.1 | 2.15× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,620.0 | 14,265.0 | 2.15× faster |
| sign | 3 elements | 223.5 | 104.1 | 2.15× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 482.2 | 224.5 | 2.15× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,131.2 | 21,454.2 | 2.15× faster |
| ndim | 1,024 elements | 161.0 | 74.7 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 382.4 | 177.3 | 2.16× faster |
| arccos | 3 elements | 219.4 | 101.6 | 2.16× faster |
| Array method: astype | 3 elements | 237.8 | 110.1 | 2.16× faster |
| Output reuse: square | 8 × 3, float64 | 217.2 | 100.5 | 2.16× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 402.0 | 186.0 | 2.16× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 825.0 | 381.7 | 2.16× faster |
| tan | 3 elements | 219.6 | 101.5 | 2.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,395.0 | 3,880.0 | 2.16× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 335,646.5 | 155,067.4 | 2.16× faster |
| rint | 3 elements | 236.0 | 109.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 484.0 | 223.5 | 2.17× faster |
| logical not | 3 elements | 227.0 | 104.8 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 244.8 | 113.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 414.7 | 191.3 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 540.6 | 249.2 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 269.2 | 123.9 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,368.0 | 1,089.8 | 2.17× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 538.5 | 247.7 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 5,700.0 | 2.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 220.5 | 101.3 | 2.18× faster |
| floor | 3 elements | 228.8 | 105.1 | 2.18× faster |
| fromiter | 3 elements | 469.8 | 215.8 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 898.4 | 412.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 476.7 | 218.8 | 2.18× faster |
| left shift | 3 elements | 245.0 | 112.3 | 2.18× faster |
| size | 1,024 elements | 203.5 | 93.2 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 363.3 | 166.2 | 2.19× faster |
| array | 3 elements | 217.5 | 99.5 | 2.19× faster |
| isscalar | 1,024 elements | 536.7 | 245.5 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 533.7 | 244.0 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 729.7 | 333.6 | 2.19× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,225.0 | 560.0 | 2.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 402.8 | 184.0 | 2.19× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,805.0 | 14,979.9 | 2.19× faster |
| logical and | 3 elements | 247.8 | 113.1 | 2.19× faster |
| ndim | 3 elements | 163.3 | 74.5 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 577.3 | 263.3 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 489.7 | 223.3 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,017.2 | 919.5 | 2.19× faster |
| Output reuse: vecdot | 8 × 3, float64 | 490.0 | 223.2 | 2.20× faster |
| Arguments: astype dtype | 8 × 3, float64 | 219.5 | 99.8 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| right shift | 3 elements | 250.5 | 113.8 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.0 | 5,700.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 694.9 | 315.6 | 2.20× faster |
| integer mod | 3 elements, int64 | 253.6 | 115.0 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,748.4 | 1,245.3 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 686.3 | 310.9 | 2.21× faster |
| bitwise not | 3 elements | 213.8 | 96.8 | 2.21× faster |
| nanmax | 1,024 elements, finite/NaN | 1,836.2 | 831.0 | 2.21× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,909.2 | 864.0 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 661.7 | 299.2 | 2.21× faster |
| integer divmod | 3 elements, int64 | 563.3 | 254.5 | 2.21× faster |
| Output reuse: less | 512 × 3, float64 | 525.7 | 237.5 | 2.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,840.0 | 830.0 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,465.0 | 660.0 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 380.7 | 171.3 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 718.8 | 323.4 | 2.22× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 235.8 | 106.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 489.5 | 220.0 | 2.23× faster |
| invert | 3 elements | 226.6 | 101.8 | 2.23× faster |
| integer floor divide | 3 elements, int64 | 250.8 | 112.6 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 5,700.0 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 701.6 | 314.8 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 711.3 | 318.8 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 529.5 | 237.3 | 2.23× faster |
| Output reuse: equal | 512 × 3, float64 | 528.2 | 236.7 | 2.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 529.0 | 237.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 5,600.0 | 2.23× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 451,295.6 | 201,935.1 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,068.4 | 925.0 | 2.24× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 550.0 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 383.0 | 171.0 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 531.0 | 237.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 662.5 | 295.3 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 716.8 | 319.5 | 2.24× faster |
| atleast 1d | 1,024 elements | 205.3 | 91.5 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,057.4 | 916.4 | 2.25× faster |
| trunc | 3 elements | 243.2 | 108.2 | 2.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 600.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 684.8 | 304.3 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 691.8 | 307.4 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 494.5 | 219.5 | 2.25× faster |
| hypot | 3 elements | 259.1 | 114.9 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,903.9 | 2,615.6 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 691.4 | 306.3 | 2.26× faster |
| 3D vector component-wise division | pre-existing rows | 271.7 | 120.3 | 2.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 698.8 | 309.4 | 2.26× faster |
| integer operator.add | 3 elements, int64 | 273.1 | 120.9 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 700.8 | 310.2 | 2.26× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 415.0 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 705.1 | 310.6 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 268.2 | 118.1 | 2.27× faster |
| minimum | 3 elements | 252.1 | 111.0 | 2.27× faster |
| atleast 1d | 3 elements | 207.5 | 91.2 | 2.28× faster |
| atleast 2d | 1,024 elements | 377.7 | 166.0 | 2.28× faster |
| sqrt | 3 elements | 211.9 | 93.1 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 243.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 680.5 | 298.8 | 2.28× faster |
| Output reuse: radians | 8 × 3, float64 | 219.2 | 96.2 | 2.28× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,090.5 | 2,672.7 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 499.0 | 218.8 | 2.28× faster |
| integer abs | 3 elements, int64 | 217.8 | 95.4 | 2.28× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 753.5 | 329.5 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,495.3 | 1,091.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.1 | 235.2 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 666.4 | 290.6 | 2.29× faster |
| result type | 3 elements | 164.9 | 71.9 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,605.7 | 5,490.2 | 2.30× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 784.8 | 341.7 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 552.0 | 240.2 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,662.7 | 6,374.7 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,413.7 | 614.5 | 2.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,396.5 | 1,476.2 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,123.0 | 1,357.0 | 2.30× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,449.0 | 628.7 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,414.0 | 612.8 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.2 | 234.8 | 2.31× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,624.5 | 3,298.2 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 350.0 | 151.3 | 2.31× faster |
| operator.floordiv | 3 elements | 262.6 | 113.5 | 2.31× faster |
| logical or | 3 elements | 248.5 | 107.4 | 2.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| Arguments: fromiter count | 8 Python integers | 527.8 | 227.8 | 2.32× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,872.5 | 1,671.2 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 554.3 | 239.1 | 2.32× faster |
| maximum | 3 elements | 249.5 | 107.6 | 2.32× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 582.3 | 251.0 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 647.3 | 278.9 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,483.6 | 1,069.9 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| copy | 1,024 elements | 477.8 | 205.5 | 2.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 920.0 | 2.33× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,429.3 | 1,904.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 572.7 | 246.1 | 2.33× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 380,096.4 | 163,267.1 | 2.33× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,042.0 | 3,024.5 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 743.0 | 318.8 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 437.8 | 187.8 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: clip | 512 × 3, float64 | 1,847.0 | 791.0 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 112.8 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,546.9 | 1,088.7 | 2.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| logical or | 1,024 elements | 747.3 | 319.2 | 2.34× faster |
| integer absolute | 3 elements, int64 | 225.5 | 96.3 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 539.8 | 230.5 | 2.34× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 511.0 | 218.2 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 734.0 | 313.3 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 538.3 | 229.7 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 615.5 | 262.5 | 2.34× faster |
| atleast 2d | 3 elements | 393.3 | 167.5 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 231.2 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 745.3 | 317.2 | 2.35× faster |
| Output reuse: concatenate | 8 × 3, float64 | 463.3 | 197.0 | 2.35× faster |
| positive | 3 elements | 217.9 | 92.6 | 2.35× faster |
| Output reuse: sqrt | 8 × 3, float64 | 201.2 | 85.5 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.3 | 309.8 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 557.4 | 236.7 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 698.4 | 296.1 | 2.36× faster |
| integer minimum | 3 elements, int64 | 240.2 | 101.8 | 2.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 206.7 | 87.5 | 2.36× faster |
| frombuffer | 1,024 elements | 225.7 | 95.5 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 690.6 | 292.2 | 2.36× faster |
| copysign | 3 elements | 265.2 | 112.2 | 2.36× faster |
| arange | 3 elements | 274.0 | 115.8 | 2.37× faster |
| frombuffer | 3 elements | 226.7 | 95.8 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,158.1 | 208,975.3 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 540.6 | 228.1 | 2.37× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,251.4 | 1,368.2 | 2.38× faster |
| argmax | 1,024 elements | 1,057.7 | 444.8 | 2.38× faster |
| Array protocol: unpickle | 3 int64 elements | 2,496.6 | 1,048.9 | 2.38× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 994.5 | 417.5 | 2.38× faster |
| integer positive | 3 elements, int64 | 227.7 | 95.5 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 730.9 | 306.3 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 574.2 | 240.6 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 714.4 | 299.2 | 2.39× faster |
| negative | 3 elements | 229.7 | 96.2 | 2.39× faster |
| bincount | 3 elements | 259.5 | 108.5 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 802.3 | 335.2 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 242.2 | 2.40× faster |
| absolute | 3 elements | 219.0 | 91.4 | 2.40× faster |
| integer maximum | 3 elements, int64 | 241.0 | 100.5 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 279.7 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 232.8 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 898.0 | 374.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 733.6 | 305.5 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 581.6 | 242.2 | 2.40× faster |
| operator.right shift | 3 elements | 266.1 | 110.8 | 2.40× faster |
| abs | 3 elements | 219.8 | 91.5 | 2.40× faster |
| squared length | 16,384 values, packed bool | 806.5 | 335.5 | 2.40× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,485.3 | 1,449.0 | 2.41× faster |
| column stack | 3 elements | 1,259.0 | 522.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.1 | 222.7 | 2.41× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,021.8 | 3,737.6 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 729.7 | 302.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,250.0 | 930.0 | 2.42× faster |
| count nonzero | 16,384 values, packed bool | 848.5 | 350.7 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 563.7 | 232.8 | 2.42× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 508.2 | 209.7 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 425.0 | 2.42× faster |
| reshape | 1,024 elements | 532.7 | 219.8 | 2.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 653.9 | 269.5 | 2.43× faster |
| unravel index | 3 elements | 528.5 | 217.7 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.3 | 228.1 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 566.0 | 232.8 | 2.43× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 22,408.0 | 9,214.5 | 2.43× faster |
| searchsorted | 1,024 elements | 9,210.0 | 3,786.3 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 682.4 | 280.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.2 | 219.9 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 687.5 | 282.4 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 538.3 | 221.1 | 2.43× faster |
| where(condition): 1d | 512 elements | 1,120.0 | 460.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 467.5 | 192.0 | 2.43× faster |
| result type | 1,024 elements | 173.7 | 71.3 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 787.1 | 323.0 | 2.44× faster |
| logical xor | 3 elements | 244.4 | 100.2 | 2.44× faster |
| nanmin | 1,024 elements, finite/NaN | 1,897.0 | 777.7 | 2.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,297.7 | 1,350.4 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 706.2 | 289.1 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 571.1 | 233.6 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.8 | 231.2 | 2.45× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,256.2 | 1,328.0 | 2.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 456.2 | 186.0 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 650.8 | 265.2 | 2.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 692.2 | 282.0 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.5 | 243.0 | 2.45× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,700.3 | 1,507.2 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 540.2 | 219.5 | 2.46× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 544.9 | 221.1 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 574.6 | 232.8 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 231.3 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 685.5 | 277.3 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 586.0 | 237.0 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 539.5 | 218.0 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 632.4 | 255.5 | 2.48× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 678.5 | 273.4 | 2.48× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,944.7 | 1,988.2 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 598.4 | 240.6 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 219.9 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 710.9 | 285.2 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 600.0 | 240.6 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 225.8 | 90.5 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 639.5 | 256.2 | 2.50× faster |
| bool | scalar 3 | 183.0 | 73.2 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 999.9 | 2.50× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 923.0 | 369.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 547.3 | 218.8 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 603.1 | 241.0 | 2.50× faster |
| round.decimals | 3 elements | 1,566.2 | 625.7 | 2.50× faster |
| diag | 32 elements | 982.3 | 391.8 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 612.1 | 244.1 | 2.51× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,341.4 | 931.3 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.8 | 948.4 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 735.5 | 292.2 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,480.9 | 985.5 | 2.52× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 218.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,524.2 | 1,000.0 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 556.2 | 220.3 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 215.6 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 246.1 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.0 | 246.5 | 2.53× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,347.7 | 928.5 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,050.0 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.3 | 248.8 | 2.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,231.6 | 1,275.8 | 2.53× faster |
| unravel index | 1,024 elements | 1,832.0 | 723.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.1 | 944.5 | 2.54× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,964.0 | 5,503.5 | 2.54× faster |
| bool | scalar 1,024 | 193.5 | 76.2 | 2.54× faster |
| operator.left shift | 3 elements | 283.6 | 111.6 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 560.9 | 220.7 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.4 | 229.7 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 236.9 | 93.1 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,338.7 | 918.4 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 218.7 | 2.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 580.1 | 227.7 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 384.8 | 151.0 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,432.4 | 1,346.9 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,416.0 | 947.7 | 2.55× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,706.5 | 5,767.5 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,227.3 | 873.4 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 743.7 | 291.0 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 220.3 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,547.6 | 995.7 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 610.9 | 238.7 | 2.56× faster |
| amax | 1,024 elements | 1,051.8 | 410.8 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 614.5 | 239.8 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 661.3 | 257.8 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 244.8 | 95.4 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.1 | 251.6 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 632.0 | 246.1 | 2.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 226.2 | 88.0 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.8 | 239.8 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,290.6 | 890.2 | 2.57× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 386.0 | 150.0 | 2.57× faster |
| shape | 3 elements | 184.0 | 71.5 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,100.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 688.3 | 267.2 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 664.5 | 257.8 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,500.0 | 6,400.0 | 2.58× faster |
| full | 1,024 elements | 786.0 | 304.0 | 2.59× faster |
| integer equal | 3 elements, int64 | 247.0 | 95.5 | 2.59× faster |
| diagonal | 1 × 3 | 501.8 | 194.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,100.0 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 546.5 | 210.9 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.8 | 250.0 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 447.5 | 172.3 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.1 | 238.3 | 2.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| shape | 1,024 elements | 183.3 | 70.3 | 2.61× faster |
| integer not equal | 3 elements, int64 | 242.8 | 93.1 | 2.61× faster |
| amin | 1,024 elements | 1,081.7 | 414.7 | 2.61× faster |
| diag | 3 elements | 755.3 | 289.5 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,283.7 | 871.3 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 777.3 | 296.5 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 255.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D vector unary plus | pre-existing rows | 241.3 | 91.9 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.4 | 235.2 | 2.63× faster |
| around.decimals | 3 elements | 1,632.3 | 620.7 | 2.63× faster |
| transpose | 1 × 3 | 323.5 | 123.0 | 2.63× faster |
| Array protocol: pickle | 3 int64 elements | 3,923.3 | 1,491.6 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 244.8 | 93.0 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 239.8 | 2.64× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,158.0 | 439.0 | 2.64× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 514.2 | 194.8 | 2.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 591.0 | 223.8 | 2.64× faster |
| not equal | 3 elements | 247.8 | 93.8 | 2.64× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,906.9 | 3,749.5 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.4 | 255.5 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 787.9 | 298.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 736.3 | 278.1 | 2.65× faster |
| 3D vector absolute value | pre-existing rows | 244.2 | 92.2 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.5 | 230.5 | 2.65× faster |
| reshape | 3 elements | 532.0 | 200.8 | 2.65× faster |
| integer pow | 3 elements, int64 | 240.9 | 90.9 | 2.65× faster |
| transpose | 16 × 64 | 324.8 | 122.5 | 2.65× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 520.0 | 196.0 | 2.65× faster |
| Arguments: unique equal nan | 512 elements | 7,040.0 | 2,650.0 | 2.66× faster |
| integer power | 3 elements, int64 | 240.8 | 90.6 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 652.0 | 245.3 | 2.66× faster |
| integer less | 3 elements, int64 | 243.7 | 91.6 | 2.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 650.0 | 2.66× faster |
| diagonal | 32 × 32 | 509.5 | 191.3 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 649.6 | 243.8 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 561.3 | 210.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,550.0 | 2.67× faster |
| integer multiply | 3 elements, int64 | 239.4 | 89.6 | 2.67× faster |
| integer less equal | 3 elements, int64 | 244.3 | 91.3 | 2.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,150.0 | 4,910.0 | 2.68× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 386.3 | 144.2 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 664.1 | 247.7 | 2.68× faster |
| equal | 3 elements | 259.1 | 96.5 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| nonzero | 3 elements | 414.5 | 154.0 | 2.69× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,737.7 | 5,474.7 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.9 | 289.1 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,657.0 | 985.9 | 2.69× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,056.2 | 5,944.8 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 669.1 | 247.7 | 2.70× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 107,729.4 | 39,844.2 | 2.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,310.0 | 4,920.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,340.0 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 247.4 | 91.3 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 649.2 | 239.5 | 2.71× faster |
| less | 3 elements | 250.8 | 92.5 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 796.9 | 293.7 | 2.71× faster |
| greater equal | 3 elements | 250.4 | 92.2 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 742.2 | 273.0 | 2.72× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 476.0 | 175.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,446.9 | 898.8 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 766.0 | 281.2 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,727.7 | 1,000.8 | 2.73× faster |
| count nonzero | 3 elements | 227.2 | 83.3 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 694.9 | 254.7 | 2.73× faster |
| Output reuse: sign | 8 × 3, float64 | 215.2 | 78.8 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 682.8 | 250.0 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 653.1 | 239.1 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| integer subtract | 3 elements, int64 | 240.7 | 88.1 | 2.73× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,525.0 | 4,950.0 | 2.73× faster |
| bitwise xor | 3 elements | 242.8 | 88.8 | 2.73× faster |
| greater | 3 elements | 250.2 | 91.5 | 2.73× faster |
| full like | 1,024 elements | 880.7 | 321.8 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 644.5 | 235.2 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 687.9 | 250.8 | 2.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 655.9 | 239.1 | 2.74× faster |
| 3D vector negation | pre-existing rows | 251.3 | 91.6 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 247.0 | 90.0 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.0 | 251.6 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 689.1 | 250.8 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 768.7 | 279.7 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 692.2 | 251.6 | 2.75× faster |
| remainder | 3 elements | 249.5 | 90.6 | 2.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,217.7 | 442.0 | 2.75× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,575.5 | 6,376.5 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 246.8 | 89.4 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,050.0 | 2.76× faster |
| mod | 3 elements | 249.8 | 90.4 | 2.76× faster |
| bitwise or | 3 elements | 242.9 | 87.9 | 2.76× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,147.0 | 2,948.2 | 2.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 624.2 | 225.8 | 2.76× faster |
| bitwise and | 3 elements | 243.9 | 88.1 | 2.77× faster |
| Output reuse: invert | 8 × 3, int64 | 205.3 | 74.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 644.1 | 231.6 | 2.78× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 400.0 | 143.7 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.5 | 246.9 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 4,686.0 | 1,682.3 | 2.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,398.0 | 860.5 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 651.2 | 233.6 | 2.79× faster |
| Array method: prod | 3 elements | 447.5 | 160.5 | 2.79× faster |
| eye | 32 × 32 | 1,012.5 | 363.0 | 2.79× faster |
| Array method: all | 1,024 elements | 843.3 | 302.0 | 2.79× faster |
| Output reuse: round | 512 × 3, float64 | 912.7 | 326.7 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.9 | 233.6 | 2.80× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 317.2 | 113.3 | 2.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,439.8 | 871.1 | 2.80× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 306.0 | 109.2 | 2.80× faster |
| integer greater | 3 elements, int64 | 255.1 | 91.0 | 2.80× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,385.0 | 850.0 | 2.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.0 | 243.4 | 2.81× faster |
| outer | 1,024 elements | 6,430.8 | 2,286.7 | 2.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.5 | 235.9 | 2.82× faster |
| flip | 1,024 elements | 346.5 | 123.0 | 2.82× faster |
| less equal | 3 elements | 261.0 | 92.6 | 2.82× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 317.2 | 112.5 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.2 | 235.9 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,635.5 | 933.6 | 2.82× faster |
| ones | 1,024 elements | 815.4 | 288.4 | 2.83× faster |
| Output reuse: abs | 8 × 3, float64 | 209.0 | 73.5 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 672.0 | 236.0 | 2.85× faster |
| vstack | 1,024 elements | 1,746.7 | 613.0 | 2.85× faster |
| eye | 2 × 2 | 781.2 | 274.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.0 | 239.8 | 2.85× faster |
| clip | 1,024 elements | 1,663.8 | 582.6 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 300.2 | 105.0 | 2.86× faster |
| 2D vector negation | pre-existing rows | 258.4 | 90.3 | 2.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 209.7 | 73.2 | 2.86× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,256.0 | 787.5 | 2.86× faster |
| squared distance | 1,024 elements | 1,258.8 | 439.0 | 2.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,590.6 | 902.3 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 243.8 | 2.87× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,391.5 | 6,405.0 | 2.87× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,183.0 | 759.5 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: floor | 8 × 3, float64 | 208.5 | 72.5 | 2.88× faster |
| Array method: any | 3 elements | 723.0 | 250.5 | 2.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 710.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: rint | 8 × 3, float64 | 200.8 | 69.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.5 | 900.0 | 2.89× faster |
| squeeze | 1 × 3 | 241.7 | 83.5 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| copy | 3 elements | 313.8 | 108.2 | 2.90× faster |
| fliplr | 3 elements | 283.5 | 97.7 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 738.7 | 254.5 | 2.90× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,828.0 | 4,064.0 | 2.91× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,089.0 | 717.7 | 2.91× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 332.7 | 2.92× faster |
| Output reuse: negative | 8 × 3, float64 | 215.0 | 73.7 | 2.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.0 | 71.5 | 2.92× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,770.5 | 4,025.5 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 270.9 | 92.6 | 2.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Array method: max | 3 elements | 382.6 | 130.6 | 2.93× faster |
| flip | 3 elements | 360.2 | 122.5 | 2.94× faster |
| int64 | scalar 3 | 212.3 | 72.2 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,869.7 | 1,315.5 | 2.94× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,215.5 | 753.0 | 2.94× faster |
| interp.periodic | 1,024 elements | 25,093.0 | 8,521.7 | 2.94× faster |
| Output reuse: signbit | 8 × 3, float64 | 215.0 | 73.0 | 2.95× faster |
| array equal | 1,024 elements | 1,120.7 | 380.5 | 2.95× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,309.7 | 1,462.0 | 2.95× faster |
| fliplr | 1,024 elements | 287.7 | 97.5 | 2.95× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.0 | 70.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| intp | scalar 3 | 213.0 | 72.0 | 2.96× faster |
| array equiv | 1,024 elements | 1,320.3 | 444.8 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,681.2 | 902.3 | 2.97× faster |
| Array method: min | 3 elements | 407.6 | 137.0 | 2.98× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 394.5 | 132.5 | 2.98× faster |
| frombuffer.offset | 3 elements | 417.5 | 140.0 | 2.98× faster |
| intp | scalar 1,024 | 213.0 | 71.2 | 2.99× faster |
| Output reuse: positive | 8 × 3, float64 | 209.8 | 70.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| int64 | scalar 1,024 | 216.2 | 72.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 343.0 | 114.1 | 3.01× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 390.5 | 129.3 | 3.02× faster |
| sort | 3 elements, non-monotonic | 621.8 | 205.3 | 3.03× faster |
| diff | 1,024 elements | 1,645.8 | 543.0 | 3.03× faster |
| frombuffer.offset | 1,024 elements | 421.3 | 138.8 | 3.04× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,890.2 | 3,916.0 | 3.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,855.0 | 610.0 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 351.6 | 115.6 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 9,670.0 | 3,170.0 | 3.05× faster |
| integer operator.less | 3 elements, int64 | 267.5 | 87.6 | 3.05× faster |
| integer operator.greater | 3 elements, int64 | 278.2 | 91.0 | 3.06× faster |
| Output reuse: isfinite | 8 × 3, float64 | 210.5 | 68.8 | 3.06× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 310.0 | 3.06× faster |
| integer operator.greater equal | 3 elements, int64 | 268.8 | 87.7 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,150.5 | 3.07× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 345.3 | 112.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: fabs | 8 × 3, float64 | 232.7 | 75.5 | 3.08× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 346.9 | 112.5 | 3.08× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,140.5 | 2,638.3 | 3.09× faster |
| integer operator.not equal | 3 elements, int64 | 269.7 | 87.4 | 3.09× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,091.7 | 1,001.3 | 3.09× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,476.3 | 477.3 | 3.09× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,702.8 | 550.5 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,065.0 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 612.9 | 197.3 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| random.randint | 1,024 elements | 9,206.5 | 2,958.2 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,941.0 | 623.0 | 3.12× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 600.0 | 3.12× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,645.0 | 1,169.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,050.0 | 3.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,880.0 | 6,683.5 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 620.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,801.0 | 1,211.8 | 3.14× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 2,210.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| integer operator.equal | 3 elements, int64 | 280.9 | 89.3 | 3.15× faster |
| trace | 32 × 32 | 759.7 | 241.5 | 3.15× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.2 | 86.2 | 3.15× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,224.2 | 1,023.5 | 3.15× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,641.7 | 16,391.7 | 3.15× faster |
| arange | 1,024 elements | 667.5 | 211.4 | 3.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 346.3 | 109.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,838.2 | 1,211.7 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,843.7 | 1,212.8 | 3.17× faster |
| around | 1,024 elements | 909.2 | 286.5 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,203.3 | 18,314.8 | 3.18× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,976.7 | 1,564.2 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,667.3 | 1,152.0 | 3.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 723.8 | 227.3 | 3.18× faster |
| integer operator.multiply | 3 elements, int64 | 269.5 | 84.6 | 3.19× faster |
| matmul | 3 elements | 450.2 | 140.8 | 3.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.0 | 87.2 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| positive | 1,024 elements | 612.9 | 191.3 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| integer operator.subtract | 3 elements, int64 | 266.3 | 83.0 | 3.21× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,759.5 | 548.0 | 3.21× faster |
| broadcast arrays | 1,024 elements | 917.5 | 285.7 | 3.21× faster |
| random.rand | 3 elements | 448.5 | 139.3 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,837.5 | 569.9 | 3.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 670.0 | 3.23× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 679.3 | 210.2 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,184.2 | 365.0 | 3.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 682.0 | 210.2 | 3.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 698.0 | 214.8 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| fromiter | 1,024 elements | 14,189.0 | 4,353.7 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,933.6 | 899.2 | 3.26× faster |
| trace | 1 × 3 | 752.5 | 230.3 | 3.27× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,300.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| Output reuse: fmax | 8 × 3, float64 | 355.7 | 108.5 | 3.28× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,178.5 | 664.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| broadcast arrays | 3 elements | 937.3 | 284.7 | 3.29× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,400.0 | 3.29× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,023.7 | 3,950.1 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,049.2 | 923.0 | 3.30× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,283.5 | 993.5 | 3.30× faster |
| cumprod | 1,024 elements | 4,531.7 | 1,371.1 | 3.31× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,250.0 | 3,400.0 | 3.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 418.7 | 126.2 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 339.0 | 101.8 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 18,106.0 | 5,436.9 | 3.33× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,097.0 | 629.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 457.5 | 137.2 | 3.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 557.7 | 167.0 | 3.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,305.0 | 690.0 | 3.34× faster |
| matmul | 1,024 elements | 932.1 | 279.0 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 675.0 | 3.35× faster |
| round | 1,024 elements | 881.2 | 262.9 | 3.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,440.7 | 428.5 | 3.36× faster |
| vstack | 3 elements | 1,322.2 | 393.0 | 3.36× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 124,068.7 | 36,867.5 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,154.7 | 936.7 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,200.0 | 3.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,018.8 | 889.8 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 681.6 | 200.8 | 3.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 687.1 | 201.6 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 835.3 | 244.7 | 3.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,742.5 | 3,141.5 | 3.42× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,840.4 | 35,622.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| count nonzero | 128 values, packed bool | 195.3 | 57.0 | 3.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,289.5 | 667.2 | 3.43× faster |
| operator.xor | 3 elements | 280.6 | 81.7 | 3.43× faster |
| array equiv | 3 elements | 1,052.3 | 306.3 | 3.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,180.9 | 634.4 | 3.44× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,194.5 | 638.3 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,150.0 | 3.44× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,301.2 | 667.2 | 3.45× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,077.5 | 602.0 | 3.45× faster |
| flatnonzero | 3 elements | 755.2 | 218.0 | 3.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 926.7 | 267.5 | 3.46× faster |
| Array method: sum | 1,024 elements | 534.9 | 154.0 | 3.47× faster |
| vecdot | 3 elements | 420.5 | 121.0 | 3.48× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 950.0 | 272.5 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,344.0 | 2,106.2 | 3.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,150.0 | 3.49× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,331.6 | 668.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,100.0 | 3.50× faster |
| rollaxis | 16 × 64 | 510.8 | 145.5 | 3.51× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,130.0 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,276.2 | 932.0 | 3.52× faster |
| Array method: prod | 1,024 elements | 1,690.8 | 479.0 | 3.53× faster |
| ones like | 1,024 elements | 1,086.5 | 307.5 | 3.53× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,285.0 | 13,361.7 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| distance | 1,024 elements | 1,698.8 | 477.9 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 979.8 | 275.5 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,114.4 | 593.7 | 3.56× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,241.0 | 628.0 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,271.9 | 635.9 | 3.57× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,127.0 | 595.3 | 3.57× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,872.0 | 3,040.5 | 3.58× faster |
| nonzero | 1,024 elements | 2,296.5 | 642.0 | 3.58× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,896.5 | 4,157.5 | 3.58× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,800.0 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 600.0 | 3.58× faster |
| Output reuse: maximum | 8 × 3, float64 | 349.2 | 97.3 | 3.59× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 696.8 | 193.8 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,393.0 | 664.5 | 3.60× faster |
| divmod | 3 elements | 582.4 | 161.7 | 3.60× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 770.3 | 213.8 | 3.60× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.8 | 146.1 | 3.61× faster |
| Output reuse: mean | 512 × 3, float64 | 6,029.5 | 1,670.2 | 3.61× faster |
| Array method: any | 1,024 elements | 884.7 | 245.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 515.0 | 3.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,849.2 | 6,602.0 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 578.9 | 160.2 | 3.61× faster |
| diff | 3 elements | 1,431.3 | 396.0 | 3.61× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,288.6 | 33,808.5 | 3.62× faster |
| ravel multi index | 3 elements | 645.2 | 178.3 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.4 | 138.0 | 3.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,408.6 | 665.2 | 3.62× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,617.3 | 1,275.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 510.0 | 3.63× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 473.2 | 130.3 | 3.63× faster |
| ix  | 1,024 elements | 1,686.6 | 464.0 | 3.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 588.7 | 161.7 | 3.64× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,059.7 | 1,389.0 | 3.64× faster |
| Output reuse: divide | 8 × 3, float64 | 358.2 | 98.3 | 3.64× faster |
| allclose | 128 × 128, strided float64, broadcast column | 50,150.5 | 13,749.2 | 3.65× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,209.6 | 33,483.0 | 3.65× faster |
| identity | 32 × 32 | 1,428.2 | 391.2 | 3.65× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,143.5 | 587.0 | 3.65× faster |
| Output reuse: add | 8 × 3, float64 | 365.2 | 99.8 | 3.66× faster |
| Output reuse: positive | 512 × 3, float64 | 748.7 | 204.5 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 670.0 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 275.0 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 280.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.9 | 139.7 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 589.5 | 160.2 | 3.68× faster |
| array equal | 3 elements | 879.7 | 238.8 | 3.68× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,337.5 | 634.4 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 591.8 | 160.5 | 3.69× faster |
| linspace: retstep=True | 512 samples | 3,100.0 | 840.0 | 3.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 4,620.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.0 | 139.6 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,470.3 | 668.0 | 3.70× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,626.6 | 33,153.2 | 3.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,343.7 | 633.6 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,963.2 | 6,199.2 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 593.7 | 160.2 | 3.71× faster |
| squared length | 128 values, packed bool | 196.5 | 53.0 | 3.71× faster |
| Output reuse: multiply | 8 × 3, float64 | 357.2 | 96.3 | 3.71× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 880.2 | 237.0 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,487.9 | 669.5 | 3.72× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 849.2 | 228.5 | 3.72× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,550.5 | 48,551.0 | 3.72× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.4 | 144.3 | 3.72× faster |
| rollaxis | 1 × 3 | 517.5 | 138.7 | 3.73× faster |
| argmin | 1,024 elements | 1,060.2 | 284.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 542.7 | 145.3 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,500.0 | 3.74× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 545.0 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 602.3 | 160.9 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 690.6 | 184.4 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 586.7 | 156.6 | 3.75× faster |
| Output reuse: subtract | 8 × 3, float64 | 359.7 | 96.0 | 3.75× faster |
| identity | 2 × 2 | 1,121.0 | 299.0 | 3.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,536.7 | 676.6 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,444.9 | 32,905.5 | 3.75× faster |
| ix  | 3 elements | 1,670.2 | 444.9 | 3.75× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.0 | 1,320.0 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,514.5 | 668.8 | 3.76× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 210.0 | 3.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 181,206.2 | 48,159.5 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 591.8 | 157.0 | 3.77× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 689.4 | 182.8 | 3.77× faster |
| operator.matmul | 1,024 elements | 876.7 | 232.3 | 3.77× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,036.7 | 3,450.2 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 525.6 | 138.6 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 455.5 | 119.8 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 648.0 | 170.3 | 3.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,579.7 | 677.3 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.7 | 136.1 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.0 | 112.1 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 595.7 | 155.5 | 3.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,434.8 | 634.4 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,659.5 | 431.5 | 3.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 580.0 | 3.85× faster |
| Output reuse: minimum | 8 × 3, float64 | 386.8 | 100.3 | 3.86× faster |
| squared length | 128 values, stepped bool | 225.7 | 58.5 | 3.86× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 457.5 | 118.5 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 655.9 | 169.5 | 3.87× faster |
| Arguments: take clip | 8 × 3, float64 | 774.0 | 200.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.6 | 112.2 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.0 | 141.9 | 3.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,468.0 | 635.2 | 3.89× faster |
| dot | 1,024 elements | 795.4 | 204.7 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.3 | 139.8 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 899.9 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,927.7 | 2,551.7 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.4 | 111.1 | 3.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 749.8 | 192.0 | 3.91× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,984.0 | 507.8 | 3.91× faster |
| hstack | 1,024 elements | 1,339.5 | 342.1 | 3.92× faster |
| flatnonzero | 1,024 elements | 2,779.3 | 709.7 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.3 | 136.4 | 3.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,612.9 | 1,175.0 | 3.93× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,505.2 | 1,910.5 | 3.93× faster |
| interp.unordered | 3 elements | 593.7 | 151.0 | 3.93× faster |
| inner | 1,024 elements | 917.8 | 233.3 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 533.0 | 135.4 | 3.94× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,648.2 | 6,005.5 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 968.7 | 246.0 | 3.94× faster |
| stack | 1,024 elements | 1,931.3 | 490.4 | 3.94× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,005.1 | 508.6 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,002.0 | 506.6 | 3.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,300.0 | 1,340.0 | 3.96× faster |
| Array method: sum | 3 elements | 381.4 | 96.3 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 449.2 | 113.2 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,320.0 | 1,340.0 | 3.97× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,398.4 | 603.9 | 3.97× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,034.0 | 4,282.8 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 549.9 | 137.8 | 3.99× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 932.0 | 233.5 | 3.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,693.4 | 1,175.4 | 3.99× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,673.8 | 669.5 | 3.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 1,650.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,444.1 | 610.2 | 4.01× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.6 | 665.6 | 4.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,054.3 | 512.5 | 4.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,542.5 | 384.5 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.4 | 106.5 | 4.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.9 | 632.0 | 4.02× faster |
| 3D vector addition | existing row, tuple as right operand | 451.2 | 112.3 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.6 | 106.9 | 4.02× faster |
| squared length | 1,024 elements | 820.7 | 204.2 | 4.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,542.2 | 632.4 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 561.2 | 139.4 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.0 | 107.5 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 556.2 | 138.0 | 4.03× faster |
| linspace: dtype=bool | 512 samples | 3,790.0 | 940.0 | 4.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,494.5 | 370.5 | 4.03× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,907.8 | 15,294.3 | 4.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,692.2 | 664.8 | 4.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,439.5 | 600.8 | 4.06× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,969.7 | 484.8 | 4.06× faster |
| interp | 3 elements | 559.8 | 137.7 | 4.07× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,804.0 | 2,651.0 | 4.08× faster |
| repeat | 1,024 elements | 1,893.0 | 463.8 | 4.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 710.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 568.5 | 139.1 | 4.09× faster |
| full | 3 elements | 524.0 | 128.0 | 4.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.5 | 632.8 | 4.10× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,302.0 | 804.5 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,715.0 | 660.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as left operand | 466.1 | 113.3 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 813.3 | 197.5 | 4.12× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,874.0 | 5,297.2 | 4.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.0 | 1,060.0 | 4.13× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,074.5 | 502.0 | 4.13× faster |
| integer true divide | 3 elements, int64 | 514.2 | 124.4 | 4.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,486.7 | 601.6 | 4.13× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,166.2 | 3,425.5 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 410.0 | 4.15× faster |
| 2D vector addition | existing row, tuple as right operand | 439.1 | 105.9 | 4.15× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,183.8 | 2,933.0 | 4.15× faster |
| 2D vector addition | existing row, tuple as left operand | 448.2 | 107.8 | 4.16× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.5 | 108.0 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.1 | 108.3 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.0 | 107.3 | 4.17× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 107,461.9 | 25,788.7 | 4.17× faster |
| deg2rad | 1,024 elements | 1,181.3 | 282.1 | 4.19× faster |
| where | 3 elements | 515.1 | 122.8 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,227.7 | 530.9 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 816.5 | 194.5 | 4.20× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 17,572.2 | 4,185.0 | 4.20× faster |
| radians | 1,024 elements | 1,190.5 | 283.5 | 4.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,157.4 | 512.9 | 4.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,752.5 | 2,080.0 | 4.21× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,343.7 | 6,258.3 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 950.0 | 4.21× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,484.9 | 6,284.9 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 455.3 | 107.8 | 4.22× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,351.2 | 556.2 | 4.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 722.0 | 170.0 | 4.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,624.2 | 1,086.3 | 4.26× faster |
| array | 1,024 elements | 18,534.0 | 4,352.6 | 4.26× faster |
| operator.matmul | 3 elements | 435.5 | 102.2 | 4.26× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 190.0 | 4.26× faster |
| cumsum | 1,024 elements | 4,715.3 | 1,105.2 | 4.27× faster |
| meshgrid | two 32-element vectors | 8,024.2 | 1,879.7 | 4.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,708.2 | 1,102.7 | 4.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,977.3 | 696.9 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 834.0 | 195.0 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 187.5 | 43.8 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| broadcast shapes | 1,024 elements | 910.8 | 212.5 | 4.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,846.9 | 664.1 | 4.29× faster |
| broadcast shapes | 3 elements | 921.5 | 214.5 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.2 | 108.4 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 189.1 | 43.7 | 4.33× faster |
| repeat | 3 elements | 627.8 | 145.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 190.6 | 43.8 | 4.35× faster |
| integer divide | 3 elements, int64 | 543.0 | 124.7 | 4.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 348.3 | 79.5 | 4.38× faster |
| Output reuse: equal | 8 × 3, float64 | 346.2 | 79.0 | 4.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,080.0 | 1,615.0 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 192.2 | 43.8 | 4.39× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.3 | 507.0 | 4.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,364.5 | 537.5 | 4.40× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,662.7 | 377.7 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.9 | 42.2 | 4.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 827.3 | 187.5 | 4.41× faster |
| indices | 32 × 32 | 2,442.5 | 553.5 | 4.41× faster |
| Output reuse: greater | 8 × 3, float64 | 349.5 | 79.0 | 4.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,376.6 | 537.1 | 4.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 726.5 | 164.0 | 4.43× faster |
| Arguments: searchsorted right | 8 elements | 693.0 | 156.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 351.3 | 79.0 | 4.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,005.0 | 675.0 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 832.4 | 186.7 | 4.46× faster |
| Output reuse: less | 8 × 3, float64 | 351.8 | 78.8 | 4.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,409.0 | 538.7 | 4.47× faster |
| Array protocol: iter | 1,024 int64 elements | 22,157.5 | 4,946.3 | 4.48× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 726.0 | 161.7 | 4.49× faster |
| integer operator.true divide | 3 elements, int64 | 546.9 | 121.7 | 4.49× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 380.2 | 84.5 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| full like | 3 elements | 712.8 | 158.2 | 4.51× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 380.5 | 84.3 | 4.51× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,017.5 | 11,716.7 | 4.52× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,681.5 | 371.2 | 4.53× faster |
| Output reuse: not equal | 8 × 3, float64 | 353.8 | 78.0 | 4.54× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,021.0 | 445.3 | 4.54× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 156.2 | 4.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 470.0 | 4.55× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 630.0 | 4.56× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,696.2 | 372.2 | 4.56× faster |
| all | 1,024 elements | 1,407.1 | 308.3 | 4.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,920.0 | 420.0 | 4.57× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,694.5 | 370.5 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,515.0 | 6,220.0 | 4.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 715.6 | 155.9 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,201.3 | 260.5 | 4.61× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,311.3 | 284.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,220.0 | 9,953.2 | 4.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,939.1 | 632.4 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,307.0 | 281.2 | 4.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 460.0 | 4.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 440.0 | 4.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,956.6 | 633.6 | 4.67× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 180.0 | 4.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,103.1 | 664.8 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,929.5 | 841.5 | 4.67× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,895.0 | 6,170.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 590.0 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,322.3 | 281.2 | 4.70× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,593.0 | 5,637.0 | 4.72× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.8 | 666.4 | 4.73× faster |
| 2D vector cross product | pre-existing rows | 346.2 | 73.2 | 4.73× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,259.9 | 6,185.0 | 4.73× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,974.0 | 416.5 | 4.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.7 | 803.1 | 4.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,814.8 | 803.1 | 4.75× faster |
| 2D vector dot product | pre-existing rows | 355.1 | 74.7 | 4.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,821.5 | 591.4 | 4.77× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 194.5 | 40.6 | 4.79× faster |
| unique: return index | 512 elements | 8,670.0 | 1,800.0 | 4.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,715.6 | 771.1 | 4.82× faster |
| zeros like: dtype=float | 8 elements | 820.0 | 170.0 | 4.82× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 217,321.0 | 44,920.0 | 4.84× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,148.2 | 5,609.2 | 4.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,067.2 | 633.6 | 4.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,270.0 | 675.0 | 4.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,068.8 | 632.8 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,083.7 | 429.0 | 4.86× faster |
| Output reuse: prod | 512 × 3, float64 | 4,299.5 | 884.0 | 4.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,770.0 | 980.0 | 4.87× faster |
| 3D vector dot product | pre-existing rows | 361.5 | 74.2 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,400.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| broadcast to | 1,024 elements | 1,597.8 | 327.5 | 4.88× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,228.8 | 5,151.1 | 4.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,097.7 | 632.0 | 4.90× faster |
| isneginf | 1,024 elements | 1,166.0 | 237.8 | 4.90× faster |
| argwhere | 1,024 elements | 3,615.1 | 737.2 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| cross | 1,024 × 3 | 16,293.0 | 3,314.0 | 4.92× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 771.5 | 156.8 | 4.92× faster |
| Output reuse: argmin | 8 × 3, float64 | 734.8 | 149.2 | 4.92× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 363.0 | 73.5 | 4.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,006.3 | 810.5 | 4.94× faster |
| degrees | 1,024 elements | 1,183.6 | 239.0 | 4.95× faster |
| broadcast to | 3 elements | 1,625.0 | 328.0 | 4.95× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,138.2 | 431.5 | 4.96× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 704.7 | 142.2 | 4.96× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,556.0 | 2,735.3 | 4.96× faster |
| Output reuse: radians | 512 × 3, float64 | 1,646.2 | 332.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,835.2 | 772.7 | 4.96× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,672.5 | 336.7 | 4.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 410.0 | 4.98× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 163,988.9 | 32,905.7 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 791.0 | 158.6 | 4.99× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,674.2 | 335.5 | 4.99× faster |
| moveaxis | 16 × 64 | 2,041.3 | 409.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,362.0 | 272.2 | 5.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,710.0 | 341.5 | 5.01× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,050.0 | 2,400.0 | 5.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,530.0 | 1,100.0 | 5.03× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,694.5 | 1,131.8 | 5.03× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,829.8 | 6,516.5 | 5.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.9 | 503.1 | 5.04× faster |
| moveaxis | 1 × 3 | 2,026.0 | 401.2 | 5.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,437.5 | 481.3 | 5.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 570.0 | 5.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,450.0 | 482.0 | 5.08× faster |
| inner | 3 elements | 479.5 | 94.3 | 5.08× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 114,024.9 | 22,410.2 | 5.09× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 113,950.1 | 22,318.2 | 5.11× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 460.0 | 5.11× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,415.7 | 277.0 | 5.11× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 112,791.1 | 22,066.0 | 5.11× faster |
| interp | 1,024 elements | 3,509.5 | 682.5 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,454.3 | 282.8 | 5.14× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,315.0 | 450.0 | 5.14× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,714.9 | 4,995.0 | 5.15× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| dot | 3 elements | 377.7 | 73.2 | 5.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,989.8 | 773.0 | 5.16× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,411.1 | 21,966.0 | 5.21× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 115,205.9 | 22,106.0 | 5.21× faster |
| stack | 3 elements | 1,349.2 | 258.8 | 5.21× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 116,928.4 | 22,426.5 | 5.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,824.9 | 350.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 116,795.6 | 22,339.2 | 5.23× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,204.9 | 5,009.9 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,435.2 | 273.8 | 5.24× faster |
| Array method: mean | 1,024 elements | 1,606.7 | 306.5 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,410.9 | 268.8 | 5.25× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,772.5 | 528.2 | 5.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,550.0 | 5,245.0 | 5.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,560.0 | 5,240.0 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,327.7 | 251.6 | 5.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 350.0 | 5.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,175.4 | 599.2 | 5.30× faster |
| prod | 1,024 elements | 2,282.2 | 430.5 | 5.30× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,963.7 | 933.0 | 5.32× faster |
| array split | 1,024 elements | 4,418.8 | 827.0 | 5.34× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,170.5 | 1,341.8 | 5.34× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,954.8 | 365.3 | 5.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 340.0 | 5.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,993.0 | 930.7 | 5.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,559.0 | 849.0 | 5.37× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,065.0 | 5,220.0 | 5.38× faster |
| squared length | 3 elements | 385.2 | 71.6 | 5.38× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,125.0 | 5,200.0 | 5.41× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,199.9 | 5,210.0 | 5.41× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,805.0 | 4,940.0 | 5.43× faster |
| rad2deg | 1,024 elements | 1,231.9 | 226.2 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 846.9 | 155.5 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 894.1 | 164.1 | 5.45× faster |
| determinant | 32 × 32 | 6,426.1 | 1,173.8 | 5.47× faster |
| split | 1,024 elements | 4,917.2 | 893.3 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.8 | 163.3 | 5.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,683.0 | 1,754.7 | 5.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 850.0 | 5.53× faster |
| 3D vector squared length | pre-existing rows | 396.1 | 71.6 | 5.53× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 219,763.2 | 39,643.2 | 5.54× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,876.2 | 878.7 | 5.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 380.0 | 5.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| linalg.det | 32 × 32 | 6,602.9 | 1,183.8 | 5.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 869.9 | 155.5 | 5.59× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,598.8 | 285.5 | 5.60× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,655.0 | 6,335.0 | 5.63× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.0 | 710.0 | 5.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,773.2 | 1,192.5 | 5.68× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,774.5 | 1,191.3 | 5.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,457.0 | 254.3 | 5.73× faster |
| Array method: mean | 3 elements | 1,456.0 | 254.0 | 5.73× faster |
| Output reuse: amin | 512 × 3, float64 | 8,577.5 | 1,496.0 | 5.73× faster |
| array split | 3 elements | 3,861.0 | 671.8 | 5.75× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,926.5 | 335.2 | 5.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,674.2 | 291.0 | 5.75× faster |
| ravel multi index | 1,024 elements | 3,950.7 | 685.0 | 5.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,191.7 | 206.2 | 5.78× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,013.5 | 348.0 | 5.79× faster |
| meshgrid | two 3-element vectors | 7,314.2 | 1,264.0 | 5.79× faster |
| Output reuse: stack | 512 × 3, float64 | 4,928.2 | 851.2 | 5.79× faster |
| diagflat | 32 elements | 2,624.3 | 453.2 | 5.79× faster |
| take | 3 elements | 680.7 | 117.0 | 5.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,671.5 | 287.3 | 5.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| around | 3 elements | 718.0 | 122.5 | 5.86× faster |
| split | 3 elements | 4,451.0 | 759.2 | 5.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 884.0 | 150.0 | 5.89× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,561.2 | 4,812.5 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| ones | 3 elements | 543.4 | 90.9 | 5.98× faster |
| 2D vector squared length | pre-existing rows | 422.1 | 70.6 | 5.98× faster |
| random.uniform | 3 elements | 1,141.0 | 190.2 | 6.00× faster |
| Output reuse: take | 512 × 3, float64 | 2,149.2 | 358.2 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 650.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,895.0 | 2,810.0 | 6.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 540.0 | 6.02× faster |
| Arguments: unique options | 512 elements | 16,820.0 | 2,770.0 | 6.07× faster |
| isclose | 1,024 elements | 10,594.3 | 1,744.5 | 6.07× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 909.8 | 149.2 | 6.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,765.0 | 450.0 | 6.14× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,977.5 | 646.5 | 6.15× faster |
| Arguments: var correction | 512 × 3, float64 | 14,349.9 | 2,325.0 | 6.17× faster |
| expand dims | 1,024 elements | 1,188.3 | 192.0 | 6.19× faster |
| Output reuse: std | 512 × 3, float64 | 16,002.7 | 2,584.2 | 6.19× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,964.5 | 478.7 | 6.19× faster |
| zeros like | 1,024 elements | 906.7 | 146.1 | 6.21× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,212.2 | 195.3 | 6.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,510.0 | 2,335.0 | 6.21× faster |
| Output reuse: var | 512 × 3, float64 | 15,672.0 | 2,519.2 | 6.22× faster |
| isposinf | 1,024 elements | 1,472.2 | 236.3 | 6.23× faster |
| Arguments: std correction | 512 × 3, float64 | 14,845.0 | 2,370.0 | 6.26× faster |
| expand dims | 3 elements | 1,199.0 | 191.3 | 6.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,262.3 | 200.3 | 6.30× faster |
| searchsorted | 3 elements | 665.2 | 105.0 | 6.34× faster |
| outer | 3 elements | 1,096.0 | 172.8 | 6.34× faster |
| hstack | 3 elements | 919.8 | 145.0 | 6.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,175.0 | 2,390.0 | 6.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,515.0 | 2,275.0 | 6.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,608.0 | 251.5 | 6.39× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,785.0 | 430.0 | 6.48× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,260.0 | 2,355.0 | 6.48× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,557.7 | 3,941.2 | 6.48× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,520.9 | 7,895.7 | 6.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,311.7 | 200.0 | 6.56× faster |
| ones like | 3 elements | 836.3 | 127.5 | 6.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 195.0 | 6.56× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,633.0 | 399.5 | 6.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,440.0 | 2,340.0 | 6.60× faster |
| argsort | 3 elements, non-monotonic | 903.7 | 136.3 | 6.63× faster |
| isneginf | 3 elements | 857.0 | 128.5 | 6.67× faster |
| diagflat | 3 elements | 2,346.0 | 350.8 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| linspace | 1,024 elements | 3,174.7 | 472.2 | 6.72× faster |
| linspace: dtype=int64 | 8 samples | 3,294.9 | 490.0 | 6.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 841.5 | 122.5 | 6.87× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 488.5 | 70.8 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| argmax | 3 elements | 774.0 | 111.3 | 6.95× faster |
| allclose | 1,024 elements | 11,776.3 | 1,684.5 | 6.99× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 410.0 | 7.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 525.0 | 75.0 | 7.00× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,787.3 | 255.0 | 7.01× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| tile | 1,024 elements | 2,289.5 | 324.0 | 7.07× faster |
| sum | 1,024 elements | 1,159.3 | 163.9 | 7.07× faster |
| Array method: all | 3 elements | 629.4 | 88.7 | 7.10× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,126.5 | 158.3 | 7.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 423.4 | 59.4 | 7.13× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 425.0 | 59.4 | 7.15× faster |
| argmin | 3 elements | 794.7 | 110.7 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 431.2 | 59.4 | 7.26× faster |
| cumsum | 3 elements | 1,042.0 | 143.5 | 7.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 434.4 | 59.4 | 7.31× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 422.7 | 57.8 | 7.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,908.7 | 260.0 | 7.34× faster |
| linspace: dtype=bool | 8 samples | 3,230.0 | 435.0 | 7.43× faster |
| round | 3 elements | 692.4 | 93.2 | 7.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 435.9 | 58.6 | 7.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,769.7 | 236.2 | 7.49× faster |
| unique: return index | 8 elements | 2,775.0 | 370.0 | 7.50× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 1,700.0 | 7.53× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,850.0 | 1,700.0 | 7.56× faster |
| nansum | 1,024 elements, finite/NaN | 4,457.5 | 589.2 | 7.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,520.0 | 1,785.0 | 7.57× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,980.7 | 260.7 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,665.0 | 350.0 | 7.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 987.2 | 128.7 | 7.67× faster |
| linspace: endpoint=False | 8 samples | 2,455.0 | 320.0 | 7.67× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 494,368.8 | 64,431.4 | 7.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 900.0 | 7.72× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,591.0 | 203.8 | 7.81× faster |
| indices | 2 × 2 | 1,696.2 | 216.3 | 7.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,850.0 | 1,000.0 | 7.85× faster |
| fabs | 1,024 elements | 2,176.5 | 276.8 | 7.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,221.7 | 155.3 | 7.87× faster |
| zeros like | 3 elements | 686.3 | 87.0 | 7.89× faster |
| any | 3 elements | 1,233.5 | 152.5 | 8.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,486.7 | 182.8 | 8.13× faster |
| Output reuse: amax | 8 × 3, float64 | 1,281.5 | 157.5 | 8.14× faster |
| isposinf | 3 elements | 1,035.8 | 127.3 | 8.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 825.5 | 101.3 | 8.15× faster |
| cumprod | 3 elements | 946.2 | 115.1 | 8.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,321.5 | 160.2 | 8.25× faster |
| Output reuse: prod | 8 × 3, float64 | 1,191.0 | 143.5 | 8.30× faster |
| ptp | 3 elements | 1,377.5 | 165.5 | 8.32× faster |
| squared length | 16,384 values, stepped bool | 5,111.0 | 611.5 | 8.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,846.0 | 220.0 | 8.39× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,954.7 | 12,734.0 | 8.40× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 441.0 | 52.5 | 8.40× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,200.2 | 142.7 | 8.41× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 440.0 | 52.3 | 8.41× faster |
| interp.periodic | 3 elements | 5,613.7 | 667.0 | 8.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,007.7 | 118.5 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 650.2 | 76.3 | 8.52× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,353.5 | 158.6 | 8.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 853.7 | 100.0 | 8.54× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,222.2 | 12,430.0 | 8.55× faster |
| Arguments: interp period | 8 elements | 5,777.0 | 676.0 | 8.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,573.4 | 183.6 | 8.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 850.0 | 8.59× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,373.6 | 12,265.2 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| interp.unordered | 1,024 elements | 42,807.0 | 4,958.7 | 8.63× faster |
| Output reuse: amin | 8 × 3, float64 | 1,294.5 | 149.5 | 8.66× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,046.0 | 12,083.2 | 8.69× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,580.0 | 181.7 | 8.70× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,806.1 | 12,145.7 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| var | 1,024 elements | 5,650.0 | 642.7 | 8.79× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,480.7 | 166.3 | 8.90× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,280.8 | 143.8 | 8.91× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 109,048.9 | 12,233.2 | 8.91× faster |
| squared distance | 3 elements | 647.4 | 72.3 | 8.95× faster |
| Output reuse: round | 8 × 3, float64 | 698.7 | 77.8 | 8.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 3D vector squared distance | pre-existing rows | 658.3 | 73.0 | 9.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,359.2 | 149.7 | 9.08× faster |
| std | 1,024 elements | 6,034.7 | 663.3 | 9.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 180.0 | 9.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 836.7 | 91.5 | 9.14× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,712.8 | 4,962.0 | 9.21× faster |
| linalg.norm | 3 elements | 776.5 | 83.8 | 9.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,376.3 | 147.7 | 9.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,255.0 | 1,100.0 | 9.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,535.0 | 1,130.0 | 9.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,265.0 | 1,100.0 | 9.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| 2D vector distance | pre-existing rows | 1,037.5 | 110.5 | 9.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| any | 1,024 elements | 1,429.0 | 152.0 | 9.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,355.0 | 250.0 | 9.42× faster |
| mean | 1,024 elements | 1,961.5 | 208.2 | 9.42× faster |
| 3D vector distance | pre-existing rows | 1,046.4 | 110.8 | 9.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,345.7 | 142.0 | 9.48× faster |
| Output reuse: all | 8 × 3, float64 | 1,241.7 | 131.0 | 9.48× faster |
| Output reuse: any | 8 × 3, float64 | 1,328.5 | 139.0 | 9.56× faster |
| roll | 1,024 elements | 4,606.5 | 479.3 | 9.61× faster |
| prod | 3 elements | 1,124.2 | 115.0 | 9.78× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,342.3 | 137.3 | 9.78× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,760.7 | 180.0 | 9.78× faster |
| 2D vector length (norm) | pre-existing rows | 786.5 | 80.4 | 9.78× faster |
| 3D vector length (norm) | pre-existing rows | 786.1 | 79.8 | 9.85× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,191.7 | 323.0 | 9.88× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,675.2 | 1,781.3 | 9.92× faster |
| distance | 3 elements | 1,028.1 | 103.6 | 9.92× faster |
| amax | 3 elements | 926.9 | 93.2 | 9.95× faster |
| clip | 3 elements | 1,416.6 | 142.3 | 9.96× faster |
| amin | 3 elements | 927.5 | 92.9 | 9.98× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,743.0 | 173.8 | 10.03× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,888.2 | 574.8 | 10.24× faster |
| Output reuse: take | 8 × 3, float64 | 1,074.3 | 104.8 | 10.25× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,448.3 | 233.8 | 10.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,485.0 | 810.0 | 10.48× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,798.5 | 170.5 | 10.55× faster |
| sum | 3 elements | 983.9 | 92.6 | 10.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,099.2 | 196.9 | 10.66× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,765.2 | 1,853.8 | 10.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,991.8 | 186.7 | 10.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,450.0 | 600.0 | 10.75× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,396.0 | 1,792.2 | 10.82× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 760.2 | 68.7 | 11.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,938.5 | 173.3 | 11.19× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,194.5 | 104.2 | 11.46× faster |
| Output reuse: any | 512 × 3, float64 | 5,133.0 | 446.0 | 11.51× faster |
| random.randint | 3 elements | 2,765.5 | 240.2 | 11.51× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,389.0 | 118.5 | 11.72× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,711.0 | 144.7 | 11.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,320.0 | 1,040.0 | 11.85× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,076.7 | 174.7 | 11.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| unique: axis=0, return counts | 512 × 2 | 138,279.8 | 11,510.0 | 12.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,250.0 | 600.0 | 12.08× faster |
| all | 3 elements | 1,143.3 | 94.4 | 12.11× faster |
| mean | 3 elements | 1,737.7 | 139.5 | 12.46× faster |
| linspace | 3 elements | 2,474.8 | 196.7 | 12.58× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,133.2 | 167.5 | 12.74× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 115,713.9 | 9,035.5 | 12.81× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,056.7 | 157.4 | 13.07× faster |
| normalize | 3 elements | 1,148.0 | 87.2 | 13.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,422.5 | 108.0 | 13.17× faster |
| determinant | 3 × 3 | 1,537.2 | 116.7 | 13.17× faster |
| unique: axis=0, return index | 512 × 2 | 139,954.8 | 10,510.0 | 13.32× faster |
| linalg.det | 3 × 3 | 1,669.1 | 124.5 | 13.41× faster |
| 3D vector normalization | pre-existing rows | 1,179.6 | 87.7 | 13.45× faster |
| 2D vector normalization | pre-existing rows | 1,237.9 | 90.1 | 13.74× faster |
| tile | 3 elements | 1,983.3 | 143.8 | 13.79× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,059.9 | 11,090.0 | 13.89× faster |
| Output reuse: isposinf | 8 × 3, float64 | 968.5 | 69.7 | 13.90× faster |
| argwhere | 3 elements | 1,660.3 | 117.4 | 14.14× faster |
| Output reuse: mean | 8 × 3, float64 | 2,275.7 | 156.8 | 14.51× faster |
| Output reuse: var | 8 × 3, float64 | 5,491.5 | 374.8 | 14.65× faster |
| roll | 3 elements | 4,401.0 | 296.3 | 14.85× faster |
| nanmax | 3 elements, finite/NaN | 1,667.2 | 111.2 | 14.99× faster |
| unique: return counts | 8 elements | 5,160.0 | 340.0 | 15.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,995.0 | 520.0 | 15.37× faster |
| Output reuse: std | 8 × 3, float64 | 5,735.7 | 368.0 | 15.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,759.9 | 12,110.0 | 15.59× faster |
| nanmin | 3 elements, finite/NaN | 1,678.2 | 106.5 | 15.76× faster |
| Array protocol: contains | 3 int64 elements | 1,070.5 | 67.1 | 15.95× faster |
| sum | 128 values, packed bool | 1,361.8 | 83.3 | 16.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,717.5 | 469.0 | 16.46× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,795.0 | 530.0 | 16.59× faster |
| Output reuse: all | 512 × 3, float64 | 7,234.7 | 432.7 | 16.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,329.7 | 316.3 | 16.85× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,857.5 | 167.5 | 17.06× faster |
| Arguments: unique equal nan | 8 elements | 4,943.2 | 286.0 | 17.28× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 226,877.6 | 12,746.0 | 17.80× faster |
| Arguments: var correction | 8 × 3, float64 | 5,349.2 | 296.3 | 18.05× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,687.2 | 148.2 | 18.13× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,644.2 | 306.3 | 18.43× faster |
| Arguments: unique options | 8 elements | 8,807.2 | 461.0 | 19.10× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,970.0 | 102.2 | 19.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,287.2 | 263.0 | 20.10× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,889.2 | 190.7 | 20.39× faster |
| Arguments: std correction | 8 × 3, float64 | 5,615.7 | 270.2 | 20.78× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,183.5 | 630.0 | 20.93× faster |
| nansum | 3 elements, finite/NaN | 2,371.2 | 113.0 | 20.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,579.0 | 264.5 | 21.09× faster |
| sum | 16,384 values, packed bool | 7,958.5 | 367.5 | 21.66× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,774.2 | 172.0 | 21.94× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,315.2 | 917.2 | 24.33× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,732.0 | 466.5 | 25.15× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,456.2 | 450.5 | 25.43× faster |
| unique | 3 elements | 5,100.0 | 178.1 | 28.64× faster |
| std | 3 elements | 5,164.5 | 160.2 | 32.24× faster |
| isclose | 3 elements | 8,447.5 | 243.0 | 34.76× faster |
| unique: axis=0, return index | 8 × 2 | 16,260.0 | 450.0 | 36.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,495.0 | 630.0 | 37.29× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,791.2 | 509.0 | 38.88× faster |
| unique: axis=0, return counts | 8 × 2 | 18,435.0 | 470.0 | 39.22× faster |
| var | 3 elements | 4,866.2 | 124.0 | 39.24× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 73,487.2 | 1,821.2 | 40.35× faster |
| allclose | 3 elements | 9,547.0 | 151.7 | 62.93× faster |
| 3D vector cross product | pre-existing rows | 11,006.5 | 97.2 | 113.24× faster |
| cross | 3 elements | 11,111.0 | 91.1 | 121.96× faster |
| Array protocol: repr | 3 int64 elements | 13,125.0 | 104.5 | 125.60× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,240.7 | 156.2 | 135.98× faster |
| coplanar | 4 points | 13,567.7 | 56.5 | 240.14× faster |
| coplanar | 1,024 points | 730,751.6 | 1,030.7 | 708.99× faster |
| get vector math | Python setting | — | 57.2 | — |
| set vector math | Python setting | — | 60.0 | — |
| vector math | Python setting | — | 979.6 | — |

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
