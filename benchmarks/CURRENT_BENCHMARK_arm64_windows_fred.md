# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-21 11:01 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2353/2437**
Output reuse at or above 2.0× NumPy: **452/620**
Median nvarray vs NumPy: **3.04× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,309.4 | 13,199.2 | 5.72× slower |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,315.2 | 13,195.7 | 5.70× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,314.8 | 6,534.0 | 2.82× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,319.9 | 6,538.3 | 2.82× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 119,243.2 | 319,451.0 | 2.68× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 119,901.7 | 297,547.2 | 2.48× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 103,074.5 | 243,567.5 | 2.36× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 103,753.2 | 244,133.3 | 2.35× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 269,396.0 | 633,206.5 | 2.35× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 111,190.0 | 257,556.8 | 2.32× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 112,663.5 | 254,722.5 | 2.26× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 112,674.5 | 254,120.0 | 2.26× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 111,353.0 | 241,281.5 | 2.17× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,382.0 | 4,996.7 | 2.10× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,999.3 | 4,118.0 | 2.06× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,309.0 | 4,567.6 | 1.98× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 201,193.7 | 396,560.0 | 1.97× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,162.1 | 4,227.7 | 1.96× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 121,291.2 | 233,990.7 | 1.93× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 121,858.5 | 232,911.0 | 1.91× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,159.8 | 4,078.1 | 1.89× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,163.3 | 4,079.3 | 1.89× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,165.6 | 4,078.1 | 1.88× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 555.1 | 1,025.0 | 1.85× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 102,055.0 | 187,785.2 | 1.84× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 554.3 | 1,019.9 | 1.84× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,095.0 | 3,852.5 | 1.84× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,159.4 | 3,923.8 | 1.82× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 553.1 | 995.3 | 1.80× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,101.0 | 3,778.2 | 1.80× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,022.0 | 3,625.5 | 1.79× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,244.8 | 4,024.5 | 1.79× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,140.0 | 3,776.5 | 1.76× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,604.8 | 4,559.7 | 1.75× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,165.6 | 3,774.2 | 1.74× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,483.0 | 6,034.8 | 1.73× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 102,603.5 | 175,773.7 | 1.71× slower |
| 2D clip with broadcast row **NumPy wins** | 512 × 3, float64, row bounds | 5,462.5 | 9,319.5 | 1.71× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,930.0 | 3,143.5 | 1.63× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,990.5 | 2,839.2 | 1.43× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,617.3 | 3,719.0 | 1.42× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 771.9 | 1.41× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 769.9 | 1.41× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,511.0 | 3,480.5 | 1.39× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 237,484.8 | 327,022.7 | 1.38× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,330.1 | 3,177.7 | 1.36× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.1 | 3,183.6 | 1.36× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,340.6 | 3,181.2 | 1.36× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,342.6 | 3,179.7 | 1.36× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,348.4 | 3,182.0 | 1.35× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,360.9 | 3,179.3 | 1.35× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 665.2 | 869.5 | 1.31× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 665.6 | 845.3 | 1.27× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 4,018.2 | 5,051.0 | 1.26× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 740.6 | 862.5 | 1.16× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 737.1 | 853.9 | 1.16× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 734.8 | 847.3 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,841.4 | 10,128.1 | 1.15× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 739.8 | 836.3 | 1.13× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 740.6 | 836.7 | 1.13× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 739.1 | 826.2 | 1.12× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,754.6 | 4,003.2 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,769.5 | 4,000.2 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 76.8 | 81.5 | 1.06× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,827.8 | 10,413.8 | 1.06× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,015.6 | 9,382.0 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,798.5 | 7,070.2 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,759.2 | 9,087.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.0 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,714.5 | 4,848.0 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,718.5 | 6,836.2 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 6,500.0 | 6,600.1 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,852.4 | 6,949.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,856.1 | 6,950.0 | 1.01× slower |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,112.7 | 10,233.7 | 1.01× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 9,284.0 | 9,335.3 | 1.01× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,650.8 | 13,724.6 | 1.01× slower |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,562.5 | 2,573.4 | 1.00× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,516.7 | 14,518.5 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.3 | 51.3 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.3 | same speed |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,126.8 | 7,121.8 | 1.00× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,458.0 | 4,443.0 | 1.00× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,197.2 | 3,179.3 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,481.3 | 4,454.3 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,038.5 | 6,963.0 | 1.01× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,000.1 | 8,900.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,139.7 | 6,071.2 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,990.8 | 10,866.2 | 1.01× faster |
| sinh | 1,024 elements | 4,940.5 | 4,881.7 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,164.5 | 5,094.2 | 1.01× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,953.1 | 13,748.4 | 1.01× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,539.3 | 4,447.7 | 1.02× faster |
| log1p | 1,024 elements | 4,858.8 | 4,757.5 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 9,000.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,681.9 | 8,491.5 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,050.0 | 1.02× faster |
| arcsin | 1,024 elements | 4,240.2 | 4,141.3 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,386.2 | 4,282.5 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 8,000.1 | 1.02× faster |
| arctan | 1,024 elements | 3,608.7 | 3,507.8 | 1.03× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,915.8 | 10,606.7 | 1.03× faster |
| log2 | 1,024 elements | 3,140.3 | 3,048.5 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,600.1 | 1.03× faster |
| log | 1,024 elements | 3,163.5 | 3,068.8 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.1 | 193.1 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.1 | 11,150.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.1 | 9,000.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,369.2 | 10,997.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,465.2 | 5,281.5 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,135.5 | 3,993.3 | 1.04× faster |
| expm1 | 1,024 elements | 2,987.0 | 2,872.0 | 1.04× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,677.7 | 2,571.9 | 1.04× faster |
| arccos | 1,024 elements | 4,227.0 | 4,059.4 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,494.0 | 4,314.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.1 | 9,100.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| exp | 1,024 elements | 2,324.3 | 2,207.5 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,183.2 | 7,761.8 | 1.05× faster |
| sin | 1,024 elements | 4,112.2 | 3,890.5 | 1.06× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,635.5 | 12,846.5 | 1.06× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,642.2 | 12,849.2 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,269.2 | 2,136.7 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 8,000.1 | 1.06× faster |
| tan | 1,024 elements | 3,723.2 | 3,502.3 | 1.06× faster |
| sin out **Below 2.0×** | 512 elements | 2,730.0 | 2,560.0 | 1.07× faster |
| Array method: tolist | 3 elements | 104.3 | 97.7 | 1.07× faster |
| cos | 1,024 elements | 2,843.1 | 2,646.2 | 1.07× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 710.5 | 660.3 | 1.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 650.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.6 | 78.3 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 94.2 | 84.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,961.8 | 44,425.5 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 94.0 | 83.5 | 1.13× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,574.2 | 12,038.7 | 1.13× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 455.2 | 403.2 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 54,964.5 | 48,589.5 | 1.13× faster |
| Array method: reshape | 1,024 elements | 151.1 | 132.5 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,829.0 | 10,317.5 | 1.15× faster |
| Array method: transpose | 3 elements | 181.5 | 157.5 | 1.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 7,200.1 | 1.15× faster |
| Array method: transpose | 1,024 elements | 180.5 | 155.0 | 1.16× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,039.2 | 14,607.4 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 136.5 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 215.2 | 181.6 | 1.19× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,550.0 | 7,200.1 | 1.19× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,290.8 | 6,980.1 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.8 | 99.2 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,907.0 | 11,374.6 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,341.4 | 1,095.9 | 1.22× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,287.8 | 6,718.0 | 1.23× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,198.7 | 4,199.2 | 1.24× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,617.5 | 8,515.7 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 98.9 | 79.0 | 1.25× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,002,477.3 | 795,857.5 | 1.26× faster |
| Array method: ravel | 1,024 elements | 99.9 | 79.0 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 361.7 | 284.5 | 1.27× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 15,007.5 | 11,721.0 | 1.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 6,899.9 | 1.28× faster |
| minimum | 512 × 1, float64 | 451.7 | 350.8 | 1.29× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 863.5 | 666.3 | 1.30× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 864.5 | 666.5 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 6,899.9 | 1.30× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,235.2 | 39,482.2 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 650.0 | 500.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,915.2 | 4,537.5 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,053.0 | 39,044.5 | 1.31× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,494.4 | 19,454.1 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,953.2 | 4,539.2 | 1.31× faster |
| Array method: reshape | 3 elements | 150.7 | 114.5 | 1.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,900.1 | 1.32× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,725.9 | 2,060.1 | 1.32× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,777.0 | 39,772.3 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 314.3 | 236.7 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,067.5 | 19,616.0 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 316.8 | 238.2 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,651.5 | 35,042.0 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,900.1 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.7 | 215.0 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 107.7 | 79.8 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,389.0 | 1,017.0 | 1.37× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 732.5 | 536.0 | 1.37× faster |
| float64 | scalar 1,024 | 108.2 | 79.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,533.6 | 1,119.3 | 1.37× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,534.7 | 6,227.8 | 1.37× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 311.3 | 227.0 | 1.37× faster |
| float64 | scalar 3 | 108.0 | 78.5 | 1.38× faster |
| negative | 1,024 elements | 422.1 | 306.2 | 1.38× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,807.0 | 147,928.0 | 1.38× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.8 | 230.8 | 1.39× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 319.3 | 226.5 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 7,799.9 | 1.43× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 266.7 | 186.5 | 1.43× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,497.7 | 3,809.4 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 267.8 | 183.7 | 1.46× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 286.0 | 196.0 | 1.46× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.0 | 203.0 | 1.46× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.7 | 220.7 | 1.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,800.1 | 1.47× faster |
| zeros | 1,024 elements | 246.8 | 166.9 | 1.48× faster |
| iterable | 1,024 elements | 110.8 | 74.7 | 1.48× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 253.0 | 170.0 | 1.49× faster |
| iterable | 3 elements | 112.3 | 75.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,493.5 | 3,639.7 | 1.51× faster |
| integer add | 1,024 elements, int64 | 480.6 | 317.4 | 1.51× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,499.9 | 5,579.5 | 1.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,900.1 | 1.53× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 395.3 | 255.2 | 1.55× faster |
| nvarray | 1,024 elements | 244.1 | 157.5 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 7,999.9 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 949.9 | 600.0 | 1.58× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,979.3 | 10,075.5 | 1.59× faster |
| nvarray | 3 elements | 134.7 | 84.4 | 1.60× faster |
| interp.periodic | 1,024 elements | 25,940.7 | 16,234.5 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,137.3 | 7,584.9 | 1.60× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,839.1 | 3,643.9 | 1.60× faster |
| abs | 1,024 elements | 425.5 | 264.9 | 1.61× faster |
| sqrt | 1,024 elements | 626.5 | 389.5 | 1.61× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 301.5 | 187.2 | 1.61× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,935.2 | 1,194.9 | 1.62× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,937.1 | 1,195.3 | 1.62× faster |
| integer operator.add | 1,024 elements, int64 | 492.0 | 303.5 | 1.62× faster |
| absolute | 1,024 elements | 429.0 | 264.6 | 1.62× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 325.5 | 200.5 | 1.62× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,935.2 | 1,188.3 | 1.63× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,940.6 | 1,189.8 | 1.63× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,947.7 | 1,187.5 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 170.0 | 103.5 | 1.64× faster |
| empty | 3 elements | 135.0 | 81.1 | 1.66× faster |
| frombuffer.writable | 3 elements | 172.0 | 103.0 | 1.67× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,986.7 | 1,189.1 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 279.0 | 166.3 | 1.68× faster |
| zeros | 3 elements | 136.0 | 80.9 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 8,250.0 | 1.68× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,504.9 | 5,047.1 | 1.69× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,467.8 | 4,997.4 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.8 | 190.0 | 1.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 8,699.9 | 1.70× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,684.8 | 989.0 | 1.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,299.9 | 1.71× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 402.7 | 235.0 | 1.71× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 725.8 | 423.4 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.5 | 167.5 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 520.4 | 302.5 | 1.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 685.2 | 397.7 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.8 | 179.5 | 1.73× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,389.1 | 1,381.2 | 1.73× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 727.7 | 419.5 | 1.73× faster |
| frombuffer | 3 elements | 174.0 | 100.3 | 1.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 8,700.1 | 1.74× faster |
| frombuffer | 1,024 elements | 173.8 | 100.0 | 1.74× faster |
| integer maximum | 1,024 elements, int64 | 520.4 | 298.8 | 1.74× faster |
| arcsinh | 3 elements | 295.3 | 169.5 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 955.5 | 545.3 | 1.75× faster |
| sinh | 3 elements | 291.8 | 165.8 | 1.76× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,523.4 | 4,840.5 | 1.76× faster |
| sin out **Below 2.0×** | 8 elements | 300.0 | 170.0 | 1.76× faster |
| empty | 1,024 elements | 157.6 | 89.2 | 1.77× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,482.8 | 1,404.7 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,267.0 | 5,242.8 | 1.77× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,183.8 | 4,627.3 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,301.8 | 733.5 | 1.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,600.1 | 1.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 7,700.1 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 529.0 | 297.0 | 1.78× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,052.2 | 1,713.0 | 1.78× faster |
| add | 1,024 elements | 495.5 | 277.2 | 1.79× faster |
| sqrt out **Below 2.0×** | 512 elements | 465.0 | 260.0 | 1.79× faster |
| arctan | 3 elements | 289.5 | 161.8 | 1.79× faster |
| arcsin | 3 elements | 287.7 | 160.5 | 1.79× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 869.2 | 484.5 | 1.79× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| log1p | 3 elements | 294.3 | 163.5 | 1.80× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.2 | 163.3 | 1.80× faster |
| integer floor divide | 3 elements, int64 | 274.3 | 152.2 | 1.80× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 303,301.0 | 168,271.3 | 1.80× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,575.0 | 870.0 | 1.81× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,642.0 | 2,010.7 | 1.81× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.5 | 164.0 | 1.81× faster |
| subtract | 1,024 elements | 496.8 | 273.7 | 1.82× faster |
| integer mod | 3 elements, int64 | 266.3 | 146.6 | 1.82× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,128.0 | 2,820.1 | 1.82× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 261.2 | 143.5 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 637.3 | 349.0 | 1.83× faster |
| expm1 | 3 elements | 287.3 | 157.3 | 1.83× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.0 | 179.3 | 1.83× faster |
| multiply | 1,024 elements | 504.2 | 275.4 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 776.2 | 422.7 | 1.84× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 370.0 | 1.84× faster |
| ones | 1,024 elements | 766.6 | 416.9 | 1.84× faster |
| copysign | 1,024 elements | 729.5 | 395.5 | 1.84× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 772.3 | 418.7 | 1.84× faster |
| integer remainder | 3 elements, int64 | 271.4 | 146.5 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 403.2 | 217.5 | 1.85× faster |
| size | 1,024 elements | 186.0 | 100.3 | 1.85× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 4,040.3 | 2,178.2 | 1.85× faster |
| size | 3 elements | 185.5 | 100.0 | 1.86× faster |
| Column-major output: square | 16 × 8, float64, transposed | 345.5 | 186.2 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.5 | 159.0 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 292.2 | 157.0 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 715.2 | 383.6 | 1.86× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 373.7 | 200.3 | 1.87× faster |
| Column-major output: add | 16 × 8, float64, transposed | 372.2 | 199.3 | 1.87× faster |
| exp | 3 elements | 283.0 | 151.2 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 965.0 | 515.5 | 1.87× faster |
| log10 | 3 elements | 293.2 | 156.5 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,267.8 | 4,943.3 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,878.6 | 2,067.6 | 1.88× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 794.5 | 423.4 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 797.7 | 425.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 986.2 | 524.5 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 692.2 | 368.0 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 798.4 | 424.2 | 1.88× faster |
| log2 | 3 elements | 282.7 | 150.0 | 1.88× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,303.8 | 4,403.7 | 1.89× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,280.1 | 4,387.3 | 1.89× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.8 | 172.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 899.9 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.9 | 508.6 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 801.6 | 424.2 | 1.89× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 404.8 | 214.2 | 1.89× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 370.7 | 196.0 | 1.89× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,138.7 | 2,716.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 744.5 | 393.0 | 1.89× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,340.3 | 7,569.3 | 1.89× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 380.5 | 200.7 | 1.90× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.0 | 149.2 | 1.90× faster |
| 2D vector component-wise division | pre-existing rows | 279.0 | 146.9 | 1.90× faster |
| arctan2 | 3 elements | 295.4 | 155.5 | 1.90× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,432.7 | 752.5 | 1.90× faster |
| isinf | 1,024 elements | 450.7 | 236.5 | 1.91× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.2 | 169.5 | 1.91× faster |
| Array method: prod | 1,024 elements | 1,748.2 | 916.7 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.5 | 170.5 | 1.91× faster |
| divmod | 1,024 elements | 7,889.0 | 4,121.4 | 1.91× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 408.5 | 213.2 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,207.0 | 4,277.6 | 1.92× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 544.3 | 283.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,299.9 | 1.92× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 731.8 | 380.0 | 1.93× faster |
| true divide | 1,024 elements | 492.9 | 255.9 | 1.93× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 731.5 | 379.7 | 1.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 698.8 | 362.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 1,400.0 | 1.93× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 736.3 | 381.5 | 1.93× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 872.0 | 451.5 | 1.93× faster |
| integer operator.power | 3 elements, int64 | 283.8 | 146.8 | 1.93× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 736.5 | 380.7 | 1.93× faster |
| ndim | 1,024 elements | 156.8 | 81.0 | 1.94× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 737.2 | 380.2 | 1.94× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 736.8 | 379.7 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,980.1 | 1,019.5 | 1.94× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,284.9 | 1,175.8 | 1.94× faster |
| ndim | 3 elements | 156.5 | 80.5 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,225.0 | 4,220.3 | 1.95× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 961.5 | 493.2 | 1.95× faster |
| square | 3 elements | 282.8 | 145.0 | 1.95× faster |
| isscalar | 1,024 elements | 455.2 | 233.3 | 1.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 10,250.0 | 1.95× faster |
| log | 3 elements | 288.7 | 147.7 | 1.95× faster |
| isnan | 1,024 elements | 457.8 | 234.0 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,232.4 | 1,140.2 | 1.96× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,233.2 | 1,138.3 | 1.96× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 374.0 | 190.5 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,237.9 | 1,139.1 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.2 | 171.5 | 1.97× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 406.5 | 206.7 | 1.97× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,240.6 | 1,138.7 | 1.97× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 404.0 | 205.0 | 1.97× faster |
| full | 1,024 elements | 715.0 | 362.7 | 1.97× faster |
| divide | 1,024 elements | 504.9 | 256.1 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,248.0 | 1,139.8 | 1.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 10,300.0 | 1.98× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,580.5 | 797.0 | 1.98× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 801.2 | 403.1 | 1.99× faster |
| isscalar | 3 elements | 452.7 | 227.5 | 1.99× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 214.0 | 107.5 | 1.99× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,985.9 | 996.9 | 1.99× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,001.2 | 1,002.3 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 752.7 | 376.6 | 2.00× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,749.6 | 1,375.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Array method: flatten | 3 elements | 176.8 | 88.4 | 2.00× faster |
| minimum | 1,024 elements | 501.4 | 250.6 | 2.00× faster |
| right shift | 1,024 elements | 527.6 | 263.5 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,755.5 | 1,375.8 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 725.0 | 361.7 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.2 | 1,192.2 | 2.00× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 370.5 | 184.8 | 2.00× faster |
| squared length | 128 values, packed bool | 209.5 | 104.2 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,392.2 | 1,189.8 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.1 | 1,186.7 | 2.01× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,415.7 | 181,139.0 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.1 | 1,185.2 | 2.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.4 | 1,189.8 | 2.02× faster |
| Column-major output: add | 16 × 8, int64, transposed | 368.0 | 182.5 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,401.6 | 1,190.6 | 2.02× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 565.0 | 280.0 | 2.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 738.3 | 364.8 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 855.5 | 422.7 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 711.7 | 351.6 | 2.02× faster |
| Output reuse: isinf | 512 × 3, float64 | 386.0 | 190.5 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 804.7 | 396.9 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,282.8 | 1,124.2 | 2.03× faster |
| maximum | 1,024 elements | 501.4 | 246.8 | 2.03× faster |
| arccos | 3 elements | 250.4 | 123.2 | 2.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 385.5 | 189.5 | 2.03× faster |
| square | 1,024 elements | 465.3 | 228.5 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 860.2 | 421.9 | 2.04× faster |
| degrees | 3 elements | 241.7 | 118.2 | 2.04× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 861.3 | 421.1 | 2.05× faster |
| tan | 3 elements | 252.7 | 123.5 | 2.05× faster |
| logical and | 3 elements | 272.1 | 132.9 | 2.05× faster |
| Output reuse: copysign | 512 × 3, float64 | 924.8 | 451.2 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 706.2 | 344.5 | 2.05× faster |
| Array method: astype | 3 elements | 221.9 | 108.1 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 868.4 | 422.7 | 2.05× faster |
| rad2deg | 3 elements | 241.9 | 117.7 | 2.06× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 363.2 | 176.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,899.9 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,800.0 | 2.06× faster |
| Arguments: empty like shape | 512 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,016.4 | 976.6 | 2.06× faster |
| Array method: copy | 1,024 elements | 360.5 | 174.5 | 2.07× faster |
| Array method: copy | 3 elements | 176.7 | 85.5 | 2.07× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 150.0 | 2.07× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,028.3 | 980.2 | 2.07× faster |
| Array method: flatten | 1,024 elements | 367.3 | 177.5 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 4,900.0 | 2.07× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 364.2 | 175.8 | 2.07× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 341.0 | 164.5 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 400.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 830.0 | 400.0 | 2.08× faster |
| fmin | 1,024 elements | 545.3 | 262.7 | 2.08× faster |
| Column-major output: less | 16 × 8, float64, transposed | 361.8 | 174.2 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,100.0 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 718.0 | 345.3 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 554.3 | 266.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 689.1 | 330.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.1 | 4,700.0 | 2.09× faster |
| cos | 3 elements | 248.5 | 119.0 | 2.09× faster |
| left shift | 1,024 elements | 510.2 | 244.3 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.1 | 4,500.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 265.6 | 2.09× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 344.7 | 164.8 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 730.5 | 349.2 | 2.09× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,932.2 | 7,135.7 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,934.0 | 924.2 | 2.09× faster |
| fmax | 1,024 elements | 545.2 | 260.5 | 2.09× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,500.9 | 4,059.8 | 2.09× faster |
| sin | 3 elements | 251.8 | 120.1 | 2.10× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 276.0 | 131.5 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.1 | 5,000.0 | 2.10× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 382.3 | 182.0 | 2.10× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 341.5 | 162.5 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 755.5 | 359.4 | 2.10× faster |
| empty like | 3 elements | 228.5 | 108.5 | 2.11× faster |
| squeeze | 1 × 16 × 64 | 259.5 | 123.0 | 2.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,650.8 | 7,416.5 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 418.7 | 198.3 | 2.11× faster |
| nanmin | 1,024 elements, finite/NaN | 1,914.3 | 906.2 | 2.11× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,663.8 | 7,413.7 | 2.11× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 362.0 | 171.3 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| signbit | 3 elements | 280.2 | 132.5 | 2.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 226.7 | 107.2 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 859.4 | 406.2 | 2.12× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 345.0 | 163.0 | 2.12× faster |
| Output reuse: signbit | 512 × 3, float64 | 350.3 | 165.5 | 2.12× faster |
| operator.divmod | 3 elements | 593.2 | 279.8 | 2.12× faster |
| radians | 3 elements | 241.8 | 114.0 | 2.12× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 348.5 | 164.3 | 2.12× faster |
| deg2rad | 3 elements | 241.5 | 113.7 | 2.12× faster |
| sqrt out | 8 elements | 255.0 | 120.0 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,476.6 | 1,165.2 | 2.13× faster |
| isinf | 3 elements | 290.2 | 136.5 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,806.0 | 7,434.3 | 2.13× faster |
| nanmax | 1,024 elements, finite/NaN | 1,934.5 | 908.5 | 2.13× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 350.3 | 164.5 | 2.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 768.3 | 360.7 | 2.13× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,215.7 | 26,854.2 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,800.8 | 7,413.7 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,766.5 | 5,985.7 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,500.0 | 2.13× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 600.0 | 2.13× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 346.2 | 162.0 | 2.14× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 348.8 | 163.2 | 2.14× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 364.0 | 170.2 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,505.9 | 1,171.1 | 2.14× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 365.5 | 170.8 | 2.14× faster |
| full like | 1,024 elements | 877.7 | 410.0 | 2.14× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,792.4 | 7,836.3 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 360.2 | 168.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,343.7 | 1,092.2 | 2.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,504.3 | 5,826.0 | 2.15× faster |
| isfinite | 3 elements | 286.7 | 133.5 | 2.15× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 846.5 | 393.8 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,517.6 | 1,171.1 | 2.15× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 366.0 | 170.2 | 2.15× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 387.0 | 179.7 | 2.15× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,040.0 | 2.15× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,246.2 | 3,828.3 | 2.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,810.0 | 840.0 | 2.15× faster |
| fmin.different | 1,024 elements | 520.0 | 240.8 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,506.6 | 1,160.2 | 2.16× faster |
| isnan | 3 elements | 292.3 | 135.2 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 742.6 | 343.4 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 365.2 | 168.8 | 2.16× faster |
| Output reuse: fmin | 512 × 3, float64 | 772.5 | 357.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,510.2 | 1,159.8 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,932.4 | 889.8 | 2.17× faster |
| pow | 3 elements | 286.3 | 131.8 | 2.17× faster |
| operator.right shift | 1,024 elements | 549.6 | 253.0 | 2.17× faster |
| hypot | 3 elements | 272.7 | 125.5 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 746.1 | 343.0 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,443.4 | 1,122.7 | 2.18× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 368.5 | 169.3 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 705.5 | 323.8 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 387.0 | 177.5 | 2.18× faster |
| power | 3 elements | 286.2 | 131.2 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 711.3 | 325.8 | 2.18× faster |
| integer negative | 1,024 elements, int64 | 418.5 | 191.6 | 2.18× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 381.2 | 174.5 | 2.18× faster |
| linspace: dtype=float64 | 512 samples | 3,430.0 | 1,570.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 368.8 | 168.8 | 2.18× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 391.0 | 178.8 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 536.5 | 245.3 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 762.1 | 348.4 | 2.19× faster |
| integer divmod | 3 elements, int64 | 578.7 | 264.5 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 583.3 | 266.5 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 748.4 | 341.8 | 2.19× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 210.0 | 2.19× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 372.2 | 169.8 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 952.0 | 434.0 | 2.19× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 309.3 | 141.0 | 2.19× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 338.5 | 154.3 | 2.19× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,496.2 | 2,505.0 | 2.19× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 549.0 | 250.2 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 776.6 | 353.9 | 2.19× faster |
| Arguments: interp period | 512 elements | 11,095.0 | 5,050.0 | 2.20× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,145.2 | 2,796.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| array | 3 elements | 235.2 | 106.8 | 2.20× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 342.5 | 155.5 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 713.3 | 323.8 | 2.20× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 295.0 | 2.20× faster |
| fromiter | 3 elements | 409.5 | 185.8 | 2.20× faster |
| operator.floordiv | 3 elements | 283.9 | 128.8 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 568.4 | 257.8 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| integer subtract | 1,024 elements, int64 | 476.8 | 215.1 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,527.3 | 1,139.8 | 2.22× faster |
| bitwise or | 1,024 elements | 480.2 | 216.4 | 2.22× faster |
| rint | 1,024 elements | 456.2 | 205.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 707.8 | 318.7 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.0 | 1,139.8 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,535.2 | 1,140.6 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,182.0 | 6,828.7 | 2.22× faster |
| Output reuse: radians | 8 × 3, float64 | 226.2 | 101.7 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 730.5 | 328.1 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.5 | 1,140.2 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.5 | 1,139.8 | 2.23× faster |
| bitwise and | 1,024 elements | 479.3 | 215.1 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.4 | 318.0 | 2.23× faster |
| bitwise xor | 1,024 elements | 478.7 | 214.5 | 2.23× faster |
| integer absolute | 1,024 elements, int64 | 427.6 | 191.5 | 2.23× faster |
| integer abs | 1,024 elements, int64 | 427.2 | 191.3 | 2.23× faster |
| around.decimals | 3 elements | 1,557.0 | 696.8 | 2.23× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,497.4 | 2,459.3 | 2.24× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,561.3 | 2,487.4 | 2.24× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 373.5 | 167.0 | 2.24× faster |
| shape | 3 elements | 174.5 | 78.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 732.8 | 327.3 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 565.6 | 252.3 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 763.7 | 340.6 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,202.7 | 982.0 | 2.24× faster |
| shape | 1,024 elements | 175.0 | 78.0 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 729.3 | 325.0 | 2.24× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,741.7 | 1,666.8 | 2.24× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 277.8 | 123.7 | 2.25× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 270.8 | 120.5 | 2.25× faster |
| concatenate | 3 elements | 447.7 | 199.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| operator.left shift | 1,024 elements | 526.9 | 234.1 | 2.25× faster |
| Array method: min | 1,024 elements | 512.6 | 227.6 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,982.4 | 879.7 | 2.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,060.0 | 470.0 | 2.26× faster |
| copysign | 3 elements | 303.5 | 134.5 | 2.26× faster |
| round.decimals | 3 elements | 1,537.8 | 679.7 | 2.26× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.9 | 251.6 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 747.3 | 329.7 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,237.5 | 986.7 | 2.27× faster |
| Array method: max | 1,024 elements | 517.3 | 228.1 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 719.1 | 316.8 | 2.27× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 897.0 | 395.0 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 719.5 | 316.4 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 718.8 | 315.6 | 2.28× faster |
| floor | 1,024 elements | 422.3 | 185.4 | 2.28× faster |
| Arguments: transpose axes | 8 × 3, float64 | 344.5 | 151.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 499.0 | 218.5 | 2.28× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,015.5 | 444.5 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,125.0 | 1,367.2 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 602.0 | 263.3 | 2.29× faster |
| bitwise not | 1,024 elements | 424.4 | 185.6 | 2.29× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 295.2 | 129.0 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 563.0 | 245.8 | 2.29× faster |
| Arguments: fromiter count | 8 Python integers | 503.0 | 219.5 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 243.8 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 516.0 | 225.0 | 2.29× faster |
| rint | 3 elements | 279.8 | 122.0 | 2.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,714.5 | 1,181.6 | 2.30× faster |
| trunc | 1,024 elements | 465.5 | 202.3 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,139.1 | 1,364.1 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 708.6 | 307.8 | 2.30× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 404.5 | 175.7 | 2.30× faster |
| invert | 3 elements | 243.6 | 105.8 | 2.30× faster |
| ones like | 1,024 elements | 1,020.5 | 443.2 | 2.30× faster |
| ceil | 1,024 elements | 418.8 | 181.8 | 2.30× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 283.0 | 122.8 | 2.30× faster |
| maximum | 3 elements | 273.6 | 118.7 | 2.30× faster |
| integer negative | 3 elements, int64 | 247.1 | 107.2 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 426.0 | 184.8 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.2 | 264.5 | 2.31× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,548.7 | 1,104.7 | 2.31× faster |
| minimum | 3 elements | 278.5 | 120.7 | 2.31× faster |
| bitwise invert | 3 elements | 244.6 | 106.0 | 2.31× faster |
| where(condition): 1d | 8 elements | 300.0 | 130.0 | 2.31× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,034.2 | 1,314.5 | 2.31× faster |
| isfinite | 1,024 elements | 441.0 | 191.0 | 2.31× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,065.3 | 3,492.2 | 2.31× faster |
| invert | 1,024 elements | 428.4 | 185.4 | 2.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 725.0 | 313.3 | 2.31× faster |
| result type | 1,024 elements | 152.1 | 65.7 | 2.32× faster |
| bitwise not | 3 elements | 245.0 | 105.8 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 718.4 | 310.2 | 2.32× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,657.3 | 160,453.7 | 2.32× faster |
| result type | 3 elements | 152.0 | 65.6 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 243.3 | 105.0 | 2.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,680.5 | 725.0 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.6 | 262.5 | 2.32× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,566.4 | 3,694.3 | 2.32× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 602.2 | 259.7 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,731.6 | 1,177.0 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 281.0 | 121.0 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,723.0 | 1,171.5 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.5 | 1,178.1 | 2.33× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 460.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,744.1 | 1,178.1 | 2.33× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 578.8 | 248.3 | 2.33× faster |
| integer minimum | 3 elements, int64 | 265.4 | 113.8 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 776.2 | 332.8 | 2.33× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,846.1 | 2,506.1 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,494.8 | 3,639.5 | 2.33× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,400.0 | 6,169.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 558.2 | 239.1 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 562.5 | 240.6 | 2.34× faster |
| transpose | 1 × 3 | 293.5 | 125.3 | 2.34× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,292.5 | 6,950.7 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 563.3 | 240.2 | 2.35× faster |
| trunc | 3 elements | 283.3 | 120.8 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 237.5 | 2.35× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 410,401.0 | 174,823.2 | 2.35× faster |
| bitwise invert | 1,024 elements | 435.3 | 185.2 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,368.0 | 1,007.4 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 744.5 | 316.4 | 2.35× faster |
| empty like | 1,024 elements | 253.0 | 107.5 | 2.35× faster |
| transpose | 16 × 64 | 295.0 | 125.3 | 2.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 588.3 | 249.2 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 263.3 | 2.36× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,570.5 | 7,011.5 | 2.36× faster |
| integer maximum | 3 elements, int64 | 265.8 | 112.4 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,972.7 | 834.0 | 2.37× faster |
| integer multiply | 1,024 elements, int64 | 784.4 | 331.5 | 2.37× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 337.2 | 142.5 | 2.37× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,778.0 | 2,438.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,370.3 | 1,000.0 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 554.3 | 233.6 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 554.3 | 233.6 | 2.37× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 807.7 | 340.3 | 2.37× faster |
| signbit | 1,024 elements | 430.0 | 181.0 | 2.38× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,839.3 | 2,452.2 | 2.38× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,890.4 | 2,473.3 | 2.38× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,533.1 | 3,580.9 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 564.1 | 236.7 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,336.5 | 1,400.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 907.0 | 380.5 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,085.0 | 455.0 | 2.38× faster |
| integer abs | 3 elements, int64 | 244.2 | 102.4 | 2.38× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 545.5 | 228.7 | 2.39× faster |
| Array protocol: unpickle | 3 int64 elements | 2,003.5 | 839.2 | 2.39× faster |
| integer less | 1,024 elements, int64 | 439.6 | 184.1 | 2.39× faster |
| integer absolute | 3 elements, int64 | 244.7 | 102.4 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 2,800.0 | 2.39× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 676.2 | 282.5 | 2.39× faster |
| bincount | 3 elements | 285.0 | 119.0 | 2.39× faster |
| integer greater | 1,024 elements, int64 | 442.4 | 184.6 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.6 | 235.9 | 2.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 219.5 | 91.5 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,880.0 | 1,200.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 557.0 | 232.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 516.3 | 215.0 | 2.40× faster |
| integer greater equal | 1,024 elements, int64 | 443.9 | 184.8 | 2.40× faster |
| reshape | 1,024 elements | 474.0 | 197.2 | 2.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,542.5 | 5,217.8 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 256.3 | 2.40× faster |
| Output reuse: add | 512 × 3, float64 | 594.2 | 247.0 | 2.41× faster |
| linspace: retstep=True | 512 samples | 3,200.0 | 1,330.0 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 538.0 | 223.5 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,659.0 | 688.3 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 555.9 | 230.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 543.3 | 225.0 | 2.41× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,294.5 | 3,433.8 | 2.42× faster |
| sqrt | 3 elements | 240.0 | 99.3 | 2.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.4 | 230.5 | 2.42× faster |
| round.decimals | 1,024 elements | 2,168.8 | 896.7 | 2.42× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 231.2 | 2.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,755.0 | 6,510.0 | 2.42× faster |
| integer less equal | 1,024 elements, int64 | 445.6 | 184.1 | 2.42× faster |
| logical xor | 3 elements | 273.6 | 113.0 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.2 | 230.5 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.7 | 256.3 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,745.0 | 6,500.0 | 2.42× faster |
| fmin | 3 elements | 312.0 | 128.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 521.0 | 215.0 | 2.42× faster |
| unravel index | 3 elements | 527.2 | 217.5 | 2.42× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 583.2 | 240.3 | 2.43× faster |
| around.decimals | 1,024 elements | 2,150.7 | 885.7 | 2.43× faster |
| integer equal | 1,024 elements, int64 | 447.3 | 184.2 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.2 | 229.7 | 2.43× faster |
| operator.xor | 1,024 elements | 494.9 | 203.6 | 2.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 322.2 | 132.5 | 2.43× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 498.5 | 205.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 227.7 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,599.9 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 550.5 | 226.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 759.4 | 311.7 | 2.44× faster |
| prod | 1,024 elements | 2,163.8 | 887.5 | 2.44× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 343.2 | 140.5 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 225.8 | 2.44× faster |
| where(condition): 2d | 512 × 2 | 4,495.0 | 1,840.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 899.9 | 2.44× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,019.8 | 1,644.2 | 2.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,070.0 | 6,570.0 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 573.4 | 234.4 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 230.5 | 2.45× faster |
| Array protocol: pickle | 3 int64 elements | 3,155.6 | 1,288.2 | 2.45× faster |
| integer operator.negative | 1,024 elements, int64 | 441.8 | 180.3 | 2.45× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,287.5 | 12,360.3 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 752.3 | 307.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 445.9 | 181.7 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.6 | 203.1 | 2.45× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 556.3 | 226.6 | 2.45× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,787.3 | 10,501.0 | 2.46× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 228.1 | 2.46× faster |
| outer | 1,024 elements | 7,531.7 | 3,065.8 | 2.46× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.5 | 228.9 | 2.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 504.3 | 205.2 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,099.9 | 2.46× faster |
| Output reuse: sum | 512 × 3, float64 | 4,039.5 | 1,642.5 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 617.2 | 250.8 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 611.3 | 248.4 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,440.0 | 585.0 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 537.5 | 218.0 | 2.47× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.5 | 227.3 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 722.7 | 293.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,050.1 | 6,099.9 | 2.47× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,004.8 | 6,081.0 | 2.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 589.8 | 239.0 | 2.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 738.7 | 299.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,100.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,100.0 | 2.48× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 251.2 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 252.3 | 2.48× faster |
| sign | 3 elements | 249.4 | 100.6 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.4 | 228.1 | 2.48× faster |
| integer operator.multiply | 1,024 elements, int64 | 791.6 | 318.7 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.8 | 228.9 | 2.48× faster |
| count nonzero | 3 elements | 230.0 | 92.5 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 248.9 | 100.1 | 2.49× faster |
| absolute | 3 elements | 249.3 | 100.2 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,250.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,700.0 | 5,900.0 | 2.49× faster |
| abs | 3 elements | 249.8 | 100.2 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,848.8 | 1,142.2 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,848.0 | 1,140.6 | 2.50× faster |
| logical or | 3 elements | 275.7 | 110.4 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,843.7 | 1,138.3 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.6 | 250.8 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 716.4 | 286.7 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 726.2 | 290.6 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 381.2 | 152.5 | 2.50× faster |
| frombuffer.offset | 3 elements | 344.3 | 137.7 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,315.0 | 925.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 444.6 | 177.6 | 2.50× faster |
| positive | 3 elements | 246.1 | 98.3 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,083.2 | 832.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,441.2 | 575.0 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.7 | 250.4 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 225.8 | 2.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,859.0 | 1,138.7 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,859.8 | 1,138.7 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 248.7 | 99.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 551.5 | 219.5 | 2.51× faster |
| 2D vector absolute value | pre-existing rows | 250.1 | 99.5 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 664.1 | 264.1 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 5,800.0 | 2.52× faster |
| mod | 1,024 elements | 7,510.8 | 2,977.3 | 2.52× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,025.3 | 6,746.2 | 2.52× faster |
| negative | 3 elements | 248.1 | 98.3 | 2.52× faster |
| where | 1,024 elements | 1,125.6 | 445.9 | 2.52× faster |
| frombuffer.offset | 1,024 elements | 348.7 | 138.0 | 2.53× faster |
| fmax | 3 elements | 316.8 | 125.2 | 2.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 591.3 | 233.5 | 2.53× faster |
| remainder | 1,024 elements | 7,494.8 | 2,958.4 | 2.53× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 564.2 | 222.7 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.0 | 5,800.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 5,800.0 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.8 | 249.6 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 3,999.9 | 2.54× faster |
| arange | 1,024 elements | 481.9 | 189.9 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,600.1 | 2,600.0 | 2.54× faster |
| integer positive | 3 elements, int64 | 249.8 | 98.4 | 2.54× faster |
| linspace: dtype=bool | 512 samples | 3,885.0 | 1,530.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 753.9 | 296.9 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 669.5 | 263.3 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,450.0 | 4,499.9 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 442.4 | 173.8 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| normalize | 1,024 elements | 1,937.8 | 761.1 | 2.55× faster |
| true divide | 3 elements | 261.1 | 102.5 | 2.55× faster |
| fabs | 3 elements | 286.7 | 112.5 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,988.3 | 1,169.9 | 2.55× faster |
| Output reuse: concatenate | 8 × 3, float64 | 534.0 | 209.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,499.9 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.5 | 989.8 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.1 | 3,950.0 | 2.56× faster |
| operator.divmod | 1,024 elements | 1,971.9 | 771.0 | 2.56× faster |
| isclose | 1,024 elements | 10,983.7 | 4,294.0 | 2.56× faster |
| diagonal | 1 × 3 | 462.3 | 180.7 | 2.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.7 | 244.9 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 536.0 | 208.8 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,980.5 | 1,160.9 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,011.3 | 1,172.3 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,010.9 | 1,171.1 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 220.3 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,304.7 | 895.7 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 534.0 | 207.5 | 2.57× faster |
| bool | scalar 1,024 | 199.7 | 77.5 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.7 | 260.2 | 2.58× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 863.0 | 334.7 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.1 | 3,800.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.2 | 258.6 | 2.58× faster |
| atleast 1d | 3 elements | 233.5 | 90.5 | 2.58× faster |
| Output reuse: sqrt | 8 × 3, float64 | 207.8 | 80.5 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,030.1 | 1,173.4 | 2.58× faster |
| Output reuse: sign | 8 × 3, float64 | 223.5 | 86.5 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,738.7 | 672.7 | 2.58× faster |
| Arguments: bincount weights | 8 elements | 359.3 | 139.0 | 2.58× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,402.1 | 3,249.9 | 2.59× faster |
| floor divide | 3 elements | 292.2 | 113.0 | 2.59× faster |
| integer not equal | 1,024 elements, int64 | 479.0 | 185.1 | 2.59× faster |
| atleast 1d | 1,024 elements | 234.2 | 90.5 | 2.59× faster |
| divide | 3 elements | 265.3 | 102.5 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 477.3 | 184.4 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 1,939.5 | 749.1 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 212.5 | 2.59× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,619.4 | 4,096.2 | 2.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 566.0 | 218.0 | 2.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 403.0 | 155.0 | 2.60× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,113.7 | 812.5 | 2.60× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,411.3 | 3,233.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 237.5 | 2.60× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.5 | 81.5 | 2.61× faster |
| unravel index | 1,024 elements | 1,912.8 | 732.7 | 2.61× faster |
| logical not | 3 elements | 245.6 | 94.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 728.9 | 278.9 | 2.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,640.0 | 1,010.0 | 2.61× faster |
| bool | scalar 3 | 199.3 | 76.2 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 484.4 | 185.2 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.8 | 239.1 | 2.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 254.7 | 97.2 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 406.3 | 155.0 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.7 | 240.2 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.1 | 3,700.0 | 2.62× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 14,315.2 | 5,447.3 | 2.63× faster |
| integer operator.power | 1,024 elements, int64 | 1,324.1 | 503.7 | 2.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 616.4 | 234.4 | 2.63× faster |
| integer floor divide | 1,024 elements, int64 | 1,408.6 | 535.3 | 2.63× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,102.0 | 45,213.0 | 2.63× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 440.0 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 626.2 | 237.5 | 2.64× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 489.1 | 185.5 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,012.5 | 1,142.2 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 237.5 | 2.64× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,168.2 | 10,291.7 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 236.7 | 2.64× faster |
| sign | 1,024 elements | 954.5 | 361.4 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,727.8 | 1,408.9 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.0 | 1,143.0 | 2.65× faster |
| column stack | 1,024 elements | 2,438.0 | 920.8 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,020.3 | 1,140.6 | 2.65× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,077.8 | 44,930.2 | 2.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 218.7 | 82.5 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.9 | 237.1 | 2.65× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,520.3 | 3,211.1 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,955.9 | 737.1 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.0 | 1,138.3 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,028.5 | 1,139.1 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.5 | 237.1 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.4 | 206.2 | 2.66× faster |
| integer operator.greater | 1,024 elements, int64 | 456.7 | 171.7 | 2.66× faster |
| concatenate | 1,024 elements | 997.0 | 374.7 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 734.0 | 275.8 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,410.9 | 1,281.3 | 2.66× faster |
| integer operator.equal | 1,024 elements, int64 | 457.3 | 171.7 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| floor | 3 elements | 249.1 | 93.3 | 2.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 458.3 | 171.6 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 920.3 | 344.5 | 2.67× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,405.5 | 3,143.1 | 2.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 218.8 | 81.8 | 2.67× faster |
| integer operator.less | 1,024 elements, int64 | 459.1 | 171.6 | 2.68× faster |
| Output reuse: invert | 8 × 3, int64 | 212.7 | 79.5 | 2.68× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,425.0 | 3,147.2 | 2.68× faster |
| Output reuse: isinf | 8 × 3, float64 | 219.0 | 81.8 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.8 | 211.7 | 2.68× faster |
| fliplr | 3 elements | 287.2 | 107.2 | 2.68× faster |
| Output reuse: rint | 8 × 3, float64 | 209.0 | 78.0 | 2.68× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,530.8 | 3,181.9 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 674.6 | 251.6 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.0 | 211.7 | 2.68× faster |
| fliplr | 1,024 elements | 288.0 | 107.3 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 253.9 | 2.69× faster |
| integer mod | 1,024 elements, int64 | 1,406.3 | 522.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,999.2 | 742.2 | 2.69× faster |
| add | 3 elements | 267.5 | 99.3 | 2.69× faster |
| linspace: dtype=int64 | 512 samples | 4,230.0 | 1,570.0 | 2.69× faster |
| reshape | 3 elements | 491.0 | 182.2 | 2.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.6 | 170.9 | 2.70× faster |
| Output reuse: floor | 8 × 3, float64 | 216.0 | 80.0 | 2.70× faster |
| fmin.different | 3 elements | 287.0 | 106.2 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 562.1 | 207.8 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.9 | 205.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 210.5 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,408.9 | 520.3 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 210.2 | 2.71× faster |
| atleast 2d | 3 elements | 409.7 | 151.2 | 2.71× faster |
| Array method: all | 1,024 elements | 1,181.3 | 435.4 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 662.8 | 244.0 | 2.72× faster |
| multiply | 3 elements | 267.9 | 98.6 | 2.72× faster |
| subtract | 3 elements | 269.0 | 99.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 247.7 | 2.72× faster |
| atleast 2d | 1,024 elements | 412.5 | 151.7 | 2.72× faster |
| diagonal | 32 × 32 | 491.0 | 180.5 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 260.4 | 95.7 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 202.3 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 246.9 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 682.4 | 250.4 | 2.73× faster |
| ceil | 3 elements | 245.1 | 89.9 | 2.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 355.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,985.5 | 1,456.5 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 671.5 | 245.3 | 2.74× faster |
| Output reuse: negative | 8 × 3, float64 | 219.0 | 80.0 | 2.74× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,627.8 | 959.7 | 2.74× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 594.0 | 216.7 | 2.74× faster |
| arange | 3 elements | 287.5 | 104.8 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,002.0 | 728.5 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 556.3 | 202.3 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: abs | 8 × 3, float64 | 219.0 | 79.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| integer operator.negative | 3 elements, int64 | 266.1 | 96.0 | 2.77× faster |
| integer less | 3 elements, int64 | 266.3 | 95.9 | 2.78× faster |
| integer equal | 3 elements, int64 | 264.5 | 95.1 | 2.78× faster |
| not equal | 3 elements | 271.6 | 97.6 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,357.7 | 844.5 | 2.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 214.5 | 76.8 | 2.79× faster |
| Output reuse: fmax | 8 × 3, float64 | 375.5 | 134.2 | 2.80× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,437.7 | 4,444.4 | 2.80× faster |
| Output reuse: trunc | 8 × 3, float64 | 215.0 | 76.8 | 2.80× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,212.0 | 1,859.0 | 2.80× faster |
| copy | 1,024 elements | 542.0 | 193.3 | 2.80× faster |
| integer greater equal | 3 elements, int64 | 270.3 | 96.3 | 2.81× faster |
| Output reuse: positive | 8 × 3, float64 | 219.0 | 78.0 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,515.6 | 895.7 | 2.81× faster |
| flip | 1,024 elements | 358.5 | 127.5 | 2.81× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,141.5 | 3,961.5 | 2.81× faster |
| operator.floordiv | 1,024 elements | 1,430.4 | 508.1 | 2.82× faster |
| integer operator.absolute | 3 elements, int64 | 259.4 | 92.0 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 672.3 | 238.3 | 2.82× faster |
| integer less equal | 3 elements, int64 | 268.1 | 94.9 | 2.83× faster |
| diag | 32 elements | 1,002.8 | 354.7 | 2.83× faster |
| integer greater | 3 elements, int64 | 268.7 | 95.0 | 2.83× faster |
| integer pow | 3 elements, int64 | 266.2 | 94.1 | 2.83× faster |
| flip | 3 elements | 362.3 | 128.0 | 2.83× faster |
| integer power | 3 elements, int64 | 266.4 | 94.1 | 2.83× faster |
| less | 3 elements | 273.2 | 96.5 | 2.83× faster |
| integer subtract | 3 elements, int64 | 265.0 | 93.5 | 2.83× faster |
| integer not equal | 3 elements, int64 | 272.4 | 96.1 | 2.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,421.1 | 501.3 | 2.83× faster |
| bitwise xor | 3 elements | 267.4 | 94.3 | 2.84× faster |
| bitwise or | 3 elements | 270.2 | 95.2 | 2.84× faster |
| integer add | 3 elements, int64 | 268.5 | 94.6 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,996.7 | 1,053.5 | 2.84× faster |
| left shift | 3 elements | 264.7 | 93.0 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 678.9 | 238.3 | 2.85× faster |
| integer multiply | 3 elements, int64 | 266.5 | 93.5 | 2.85× faster |
| equal | 3 elements | 275.7 | 96.6 | 2.85× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 628.5 | 220.2 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 235.9 | 2.85× faster |
| 2D vector unary plus | pre-existing rows | 259.3 | 90.8 | 2.86× faster |
| less equal | 3 elements | 280.5 | 98.2 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| bitwise and | 3 elements | 270.3 | 94.6 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.5 | 237.1 | 2.86× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,092.5 | 1,080.5 | 2.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,123.8 | 741.4 | 2.86× faster |
| matmul | 1,024 elements | 932.0 | 325.3 | 2.87× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,130.0 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.8 | 90.2 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 675.0 | 235.2 | 2.87× faster |
| 3D vector unary plus | pre-existing rows | 260.5 | 90.7 | 2.87× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,383.0 | 1,874.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| nonzero | 3 elements | 409.0 | 142.2 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 675.0 | 234.4 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.0 | 234.4 | 2.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 492.6 | 171.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 674.2 | 234.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 233.6 | 2.88× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 649.5 | 225.2 | 2.88× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,555.5 | 5,391.2 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,299.9 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 557.2 | 192.8 | 2.89× faster |
| Array method: min | 3 elements | 416.9 | 144.2 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 5,300.0 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 262.7 | 90.7 | 2.90× faster |
| greater | 3 elements | 279.5 | 96.5 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 676.6 | 233.6 | 2.90× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 647.5 | 223.5 | 2.90× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,075.3 | 1,750.2 | 2.90× faster |
| integer pow | 1,024 elements, int64 | 1,307.0 | 450.7 | 2.90× faster |
| greater equal | 3 elements | 283.8 | 97.8 | 2.90× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 646.0 | 222.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,957.8 | 1,706.0 | 2.91× faster |
| linspace: endpoint=False | 512 samples | 2,965.0 | 1,020.0 | 2.91× faster |
| 2D vector addition | indexed row, tuple as right operand | 561.5 | 193.1 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.0 | 232.0 | 2.91× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 695.7 | 239.1 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,303.0 | 1,135.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,746.0 | 59,877.3 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,550.0 | 4,300.0 | 2.92× faster |
| integer power | 1,024 elements, int64 | 1,310.7 | 448.9 | 2.92× faster |
| Array method: max | 3 elements | 419.1 | 143.5 | 2.92× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.3 | 220.8 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.3 | 232.4 | 2.92× faster |
| right shift | 3 elements | 269.9 | 92.3 | 2.92× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,063.9 | 1,388.9 | 2.93× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,010.3 | 687.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| allclose | 1,024 elements | 12,371.5 | 4,220.8 | 2.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 647.0 | 220.2 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,960.9 | 667.2 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,031.6 | 690.6 | 2.94× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,226.5 | 3,474.4 | 2.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,209.8 | 7,545.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,029.7 | 689.1 | 2.95× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,067.5 | 59,298.2 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 570.0 | 192.7 | 2.96× faster |
| diag | 3 elements | 789.7 | 266.8 | 2.96× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,402.6 | 3,513.9 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 5,200.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,200.0 | 2.96× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,974.7 | 1,004.3 | 2.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 587.3 | 198.2 | 2.96× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 683.6 | 230.5 | 2.97× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,830.8 | 3,648.5 | 2.97× faster |
| Output reuse: fmin | 8 × 3, float64 | 374.0 | 125.8 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 402.3 | 135.2 | 2.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 702.5 | 236.0 | 2.98× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 619.8 | 208.2 | 2.98× faster |
| int64 | scalar 1,024 | 223.5 | 75.0 | 2.98× faster |
| column stack | 3 elements | 1,316.3 | 441.5 | 2.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,289.8 | 1,103.1 | 2.98× faster |
| intp | scalar 1,024 | 223.7 | 75.0 | 2.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,440.5 | 817.5 | 2.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 579.6 | 194.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,950.0 | 5,000.0 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,141.8 | 715.6 | 2.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 563.5 | 188.2 | 2.99× faster |
| 2D vector addition | indexed row, tuple as left operand | 566.3 | 189.0 | 3.00× faster |
| intp | scalar 3 | 224.0 | 74.7 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,099.9 | 1,700.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 5,000.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 5,000.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 540.0 | 3.00× faster |
| int64 | scalar 3 | 224.2 | 74.7 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 199.9 | 3.00× faster |
| squeeze | 1 × 3 | 288.3 | 96.0 | 3.00× faster |
| Output reuse: divide | 8 × 3, float64 | 362.5 | 120.7 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 691.0 | 229.7 | 3.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 563.8 | 187.4 | 3.01× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 544.0 | 180.8 | 3.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 586.8 | 195.0 | 3.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,123.4 | 705.5 | 3.01× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,339.3 | 7,415.8 | 3.01× faster |
| Array method: sum | 1,024 elements | 598.2 | 198.5 | 3.01× faster |
| 3D vector negation | pre-existing rows | 266.0 | 88.2 | 3.02× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 697.3 | 231.2 | 3.02× faster |
| remainder | 3 elements | 286.8 | 95.0 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 587.7 | 194.4 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,265.2 | 4,387.5 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 570.6 | 188.6 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 407.0 | 134.4 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,308.6 | 1,092.2 | 3.03× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.4 | 231.2 | 3.03× faster |
| mod | 3 elements | 288.1 | 95.0 | 3.03× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,385.2 | 4,405.3 | 3.04× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,645.3 | 16,974.0 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,150.0 | 3.04× faster |
| Output reuse: add | 8 × 3, float64 | 370.7 | 121.8 | 3.04× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 823.5 | 270.5 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 554.3 | 182.0 | 3.05× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,317.6 | 2,730.3 | 3.05× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,071.0 | 8,552.3 | 3.05× faster |
| count nonzero | 128 values, packed bool | 207.3 | 68.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,322.2 | 761.0 | 3.05× faster |
| clip | 1,024 elements | 1,975.5 | 646.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 849.9 | 3.06× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 1,650.0 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 409.4 | 133.6 | 3.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 581.7 | 189.6 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,108.6 | 686.7 | 3.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 580.7 | 189.1 | 3.07× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,624.5 | 9,318.0 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,105.9 | 685.5 | 3.07× faster |
| linalg.norm | 1,024 elements | 1,263.2 | 409.9 | 3.08× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 360.0 | 3.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,676.8 | 3,135.3 | 3.09× faster |
| eye | 32 × 32 | 1,070.5 | 346.5 | 3.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.1 | 1,099.2 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 2,200.0 | 3.09× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,119.5 | 6,174.8 | 3.10× faster |
| logical and | 1,024 elements | 1,022.5 | 330.2 | 3.10× faster |
| 2D vector negation | pre-existing rows | 270.6 | 87.3 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| Array method: any | 3 elements | 805.5 | 259.7 | 3.10× faster |
| Output reuse: round | 512 × 3, float64 | 802.5 | 258.5 | 3.10× faster |
| squared distance | 1,024 elements | 1,376.0 | 443.2 | 3.10× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,751.0 | 562.3 | 3.11× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,181.8 | 1,663.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 564.1 | 180.5 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 3,900.0 | 3.13× faster |
| random.rand | 1,024 elements | 3,836.0 | 1,224.8 | 3.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 178.1 | 3.13× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,753.5 | 559.7 | 3.13× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,760.8 | 562.0 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 3,950.0 | 3.14× faster |
| Array method: astype | 1,024 elements | 660.5 | 210.3 | 3.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,372.7 | 6,162.3 | 3.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 242.3 | 77.0 | 3.15× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,978.3 | 5,395.3 | 3.15× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 579.6 | 184.0 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,996.1 | 632.8 | 3.15× faster |
| eye | 2 × 2 | 764.0 | 242.0 | 3.16× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,119.0 | 1,303.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 622.3 | 196.5 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 564.8 | 178.1 | 3.17× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,511.4 | 2,682.3 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 849.9 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 730.0 | 3.18× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,820.0 | 6,550.0 | 3.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 581.1 | 182.8 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,988.7 | 939.1 | 3.18× faster |
| Output reuse: multiply | 8 × 3, float64 | 367.8 | 115.5 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.1 | 2,100.0 | 3.19× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,010.7 | 629.3 | 3.20× faster |
| Output reuse: subtract | 8 × 3, float64 | 367.5 | 115.0 | 3.20× faster |
| floor divide | 1,024 elements | 7,521.8 | 2,353.2 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 750.0 | 3.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 750.0 | 3.20× faster |
| not equal | 1,024 elements | 594.2 | 185.6 | 3.20× faster |
| matmul | 3 elements | 504.5 | 157.2 | 3.21× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 833.5 | 259.7 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,550.0 | 3,899.9 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 732.0 | 227.3 | 3.22× faster |
| less equal | 1,024 elements | 599.0 | 185.8 | 3.22× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,532.1 | 2,645.9 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,202.0 | 681.3 | 3.23× faster |
| greater equal | 1,024 elements | 598.9 | 185.2 | 3.23× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.5 | 219.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,799.9 | 2,100.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 2,100.0 | 3.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,130.0 | 2,200.0 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 725.0 | 3.24× faster |
| copy | 3 elements | 343.7 | 106.0 | 3.24× faster |
| equal | 1,024 elements | 599.8 | 184.9 | 3.24× faster |
| Output reuse: copysign | 8 × 3, float64 | 370.0 | 114.0 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 3,850.0 | 3.25× faster |
| greater | 1,024 elements | 599.9 | 184.7 | 3.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,900.0 | 3.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 3,900.0 | 3.26× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,250.7 | 34,092.8 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 742.6 | 227.3 | 3.27× faster |
| 3D vector addition | pre-existing rows | 283.7 | 86.8 | 3.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,268.8 | 693.5 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,300.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 567.6 | 173.4 | 3.27× faster |
| less | 1,024 elements | 602.0 | 183.9 | 3.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 290.0 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 939.0 | 286.5 | 3.28× faster |
| Array method: prod | 3 elements | 514.8 | 157.0 | 3.28× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,430.0 | 1,350.0 | 3.28× faster |
| operator.matmul | 1,024 elements | 950.8 | 289.7 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,900.0 | 3.28× faster |
| 2D vector addition | pre-existing rows | 281.7 | 85.8 | 3.28× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 628.8 | 191.5 | 3.28× faster |
| 3D vector subtraction | pre-existing rows | 283.8 | 86.4 | 3.28× faster |
| diff | 3 elements | 1,330.5 | 405.0 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 675.4 | 205.1 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,850.0 | 3,900.0 | 3.29× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 110,798.7 | 33,607.5 | 3.30× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,140.0 | 952.3 | 3.30× faster |
| logical or | 1,024 elements | 1,021.0 | 309.3 | 3.30× faster |
| 3D vector component-wise division | pre-existing rows | 279.9 | 84.6 | 3.31× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.3 | 85.6 | 3.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,800.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 464.8 | 140.1 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 465.8 | 140.3 | 3.32× faster |
| 2D vector addition | existing row, tuple as right operand | 469.2 | 141.2 | 3.32× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.7 | 171.1 | 3.32× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 467.8 | 140.5 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,991.8 | 597.7 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D vector subtraction | pre-existing rows | 284.1 | 85.2 | 3.33× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 675.0 | 202.3 | 3.34× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.5 | 84.3 | 3.34× faster |
| 2D vector subtraction | existing row, tuple as right operand | 470.5 | 140.8 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 3,800.0 | 3.34× faster |
| random.rand | 3 elements | 452.2 | 135.3 | 3.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,424.5 | 1,024.5 | 3.34× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 290.0 | 3.34× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 484.5 | 144.8 | 3.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,419.7 | 1,022.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.1 | 2,150.0 | 3.35× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 858.5 | 256.3 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.1 | 2,000.0 | 3.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 605.0 | 3.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 562.1 | 167.2 | 3.36× faster |
| count nonzero | 16,384 values, packed bool | 788.0 | 234.3 | 3.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 459.4 | 136.4 | 3.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 715.0 | 3.37× faster |
| diff | 1,024 elements | 1,574.0 | 466.8 | 3.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,015.2 | 597.3 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| linalg.det | 32 × 32 | 6,549.0 | 1,939.6 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,039.1 | 603.9 | 3.38× faster |
| operator.xor | 3 elements | 281.3 | 83.1 | 3.39× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,482.0 | 1,619.3 | 3.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.6 | 201.2 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 464.5 | 136.8 | 3.40× faster |
| determinant | 32 × 32 | 6,544.4 | 1,926.3 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,799.9 | 2,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| repeat | 1,024 elements | 1,768.2 | 519.7 | 3.40× faster |
| logical xor | 1,024 elements | 930.0 | 272.8 | 3.41× faster |
| count nonzero | 1,024 elements | 589.8 | 173.0 | 3.41× faster |
| cumprod | 1,024 elements | 4,357.8 | 1,277.7 | 3.41× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,081.7 | 2,955.5 | 3.41× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 690.0 | 202.0 | 3.42× faster |
| integer divide | 3 elements, int64 | 576.5 | 168.6 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,800.0 | 3.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 485.0 | 141.7 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,935.5 | 564.8 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,199.9 | 2,100.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,187.9 | 929.7 | 3.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 490.8 | 143.1 | 3.43× faster |
| operator.left shift | 3 elements | 282.8 | 82.3 | 3.44× faster |
| random.uniform | 1,024 elements | 4,732.5 | 1,375.5 | 3.44× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,450.5 | 421.3 | 3.44× faster |
| operator.right shift | 3 elements | 281.3 | 81.7 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,199.9 | 1,800.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,250.0 | 3.45× faster |
| integer operator.equal | 3 elements, int64 | 282.3 | 81.9 | 3.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 380.0 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 716.8 | 207.8 | 3.45× faster |
| all | 1,024 elements | 1,586.2 | 459.7 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 462.5 | 134.0 | 3.45× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.1 | 3,100.0 | 3.45× faster |
| Arguments: searchsorted right | 8 elements | 633.5 | 183.5 | 3.45× faster |
| rollaxis | 1 × 3 | 534.5 | 154.8 | 3.45× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.0 | 83.4 | 3.45× faster |
| rollaxis | 16 × 64 | 534.2 | 154.5 | 3.46× faster |
| integer operator.bitwise and | 3 elements, int64 | 288.1 | 83.3 | 3.46× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.0 | 229.8 | 3.46× faster |
| integer true divide | 3 elements, int64 | 583.3 | 168.6 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 1,950.0 | 3.46× faster |
| 2D vector addition | existing row, tuple as left operand | 472.6 | 136.5 | 3.46× faster |
| array equiv | 3 elements | 1,124.7 | 324.8 | 3.46× faster |
| 3D vector addition | existing row, tuple as right operand | 495.0 | 142.7 | 3.47× faster |
| integer operator.add | 3 elements, int64 | 283.5 | 81.7 | 3.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,616.4 | 753.9 | 3.47× faster |
| integer operator.greater equal | 3 elements, int64 | 284.8 | 81.9 | 3.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,954.3 | 1,136.5 | 3.48× faster |
| integer operator.less equal | 3 elements, int64 | 285.1 | 81.8 | 3.49× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,965.5 | 563.7 | 3.49× faster |
| positive | 1,024 elements | 645.2 | 184.7 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 726.6 | 207.8 | 3.50× faster |
| squared length | 16,384 values, packed bool | 790.3 | 226.0 | 3.50× faster |
| 2D vector subtraction | existing row, tuple as left operand | 479.1 | 137.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| dot | 1,024 elements | 841.5 | 240.2 | 3.50× faster |
| Arguments: unique equal nan | 512 elements | 7,850.0 | 2,240.0 | 3.50× faster |
| integer operator.subtract | 3 elements, int64 | 282.1 | 80.4 | 3.51× faster |
| logical not | 1,024 elements | 675.4 | 192.3 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 463.0 | 131.8 | 3.51× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,155.0 | 328.0 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,275.0 | 1,497.0 | 3.52× faster |
| integer operator.less | 3 elements, int64 | 288.4 | 81.8 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,905.0 | 540.0 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,210.0 | 3.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 487.2 | 137.9 | 3.53× faster |
| integer operator.multiply | 3 elements, int64 | 281.5 | 79.6 | 3.54× faster |
| 3D vector addition | existing row, tuple as left operand | 488.3 | 137.9 | 3.54× faster |
| vstack | 1,024 elements | 2,010.0 | 566.7 | 3.55× faster |
| integer operator.greater | 3 elements, int64 | 290.6 | 81.9 | 3.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,994.5 | 561.7 | 3.55× faster |
| inner | 1,024 elements | 977.0 | 275.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| integer operator.not equal | 3 elements, int64 | 291.3 | 81.9 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,301.6 | 927.0 | 3.56× faster |
| 3D vector subtraction | existing row, tuple as left operand | 494.5 | 138.7 | 3.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 630.9 | 176.6 | 3.57× faster |
| trace | 32 × 32 | 783.3 | 219.2 | 3.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,334.4 | 932.8 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,117.2 | 871.5 | 3.58× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 478.9 | 133.7 | 3.58× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,894.2 | 1,085.8 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 632.0 | 176.2 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 616.8 | 171.9 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,109.8 | 865.6 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 657.0 | 182.8 | 3.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,361.7 | 934.8 | 3.60× faster |
| array equal | 3 elements | 977.0 | 271.5 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,199.9 | 2,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 2,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 2,000.0 | 3.60× faster |
| ravel multi index | 3 elements | 672.2 | 186.5 | 3.60× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,271.3 | 33,070.5 | 3.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,830.5 | 1,061.7 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,423.4 | 671.1 | 3.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,046.9 | 566.4 | 3.61× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,394.5 | 6,747.7 | 3.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 661.3 | 182.8 | 3.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,837.5 | 1,060.5 | 3.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 658.6 | 182.0 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,038.7 | 2,497.7 | 3.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,835.2 | 1,059.4 | 3.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,065.2 | 570.3 | 3.62× faster |
| trace | 1 × 3 | 754.7 | 208.3 | 3.62× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 464.9 | 128.3 | 3.62× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,646.0 | 32,983.7 | 3.63× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,384.4 | 380.4 | 3.64× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,679.8 | 6,776.6 | 3.64× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,252.0 | 3,361.2 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,299.9 | 2,000.0 | 3.65× faster |
| broadcast arrays | 1,024 elements | 869.8 | 238.3 | 3.65× faster |
| broadcast arrays | 3 elements | 869.5 | 238.2 | 3.65× faster |
| Output reuse: positive | 512 × 3, float64 | 752.2 | 206.0 | 3.65× faster |
| Output reuse: prod | 512 × 3, float64 | 3,815.5 | 1,044.2 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 642.6 | 175.8 | 3.66× faster |
| Arguments: take clip | 8 × 3, float64 | 702.3 | 192.0 | 3.66× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,935.0 | 528.8 | 3.66× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,255.7 | 3,348.5 | 3.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 664.1 | 181.3 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,103.9 | 2,476.6 | 3.68× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,568.5 | 55,649.2 | 3.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,275.0 | 890.6 | 3.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.5 | 152.3 | 3.68× faster |
| integer operator.matmul | 3 elements, int64 | 498.2 | 135.1 | 3.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.8 | 153.1 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 622.7 | 168.7 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 481.3 | 130.3 | 3.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.3 | 183.2 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.8 | 152.3 | 3.71× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 721.5 | 194.5 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 556.6 | 150.0 | 3.71× faster |
| identity | 32 × 32 | 1,391.0 | 374.5 | 3.71× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,942.5 | 3,484.0 | 3.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 672.3 | 180.9 | 3.72× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,841.0 | 2,647.5 | 3.72× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,118.8 | 1,645.5 | 3.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 684.0 | 183.6 | 3.73× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,051.0 | 1,355.5 | 3.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,062.9 | 553.1 | 3.73× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,104.7 | 564.2 | 3.73× faster |
| Output reuse: minimum | 8 × 3, float64 | 378.7 | 101.5 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 566.0 | 151.6 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,799.9 | 749.9 | 3.73× faster |
| Output reuse: maximum | 8 × 3, float64 | 378.2 | 101.2 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 628.1 | 168.0 | 3.74× faster |
| ix  | 1,024 elements | 1,572.2 | 420.3 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 404.5 | 108.1 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 240.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 665.6 | 177.3 | 3.75× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,096.5 | 1,356.8 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,363.7 | 895.3 | 3.76× faster |
| array equiv | 1,024 elements | 1,554.3 | 413.7 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,485.0 | 3.76× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 560.9 | 149.2 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 627.3 | 166.4 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 627.3 | 166.4 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 633.6 | 168.0 | 3.77× faster |
| divmod | 3 elements | 620.8 | 164.5 | 3.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 180.5 | 3.78× faster |
| cross | 1,024 × 3 | 16,878.5 | 4,460.9 | 3.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 195.3 | 51.6 | 3.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 195.3 | 51.6 | 3.78× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,065.8 | 543.7 | 3.80× faster |
| ix  | 3 elements | 1,568.6 | 412.8 | 3.80× faster |
| squared length | 1,024 elements | 874.4 | 230.1 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,675.8 | 966.4 | 3.80× faster |
| vstack | 3 elements | 1,380.0 | 362.5 | 3.81× faster |
| squared length | 128 values, stepped bool | 253.5 | 66.5 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,686.3 | 966.4 | 3.81× faster |
| distance | 1,024 elements | 1,853.6 | 485.3 | 3.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,419.5 | 894.9 | 3.82× faster |
| array equal | 1,024 elements | 1,366.0 | 357.2 | 3.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,284.8 | 857.8 | 3.83× faster |
| Arguments: index range | 512 × 3, float64 | 17,160.0 | 4,480.0 | 3.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,251.2 | 326.5 | 3.83× faster |
| interp.unordered | 3 elements | 666.2 | 173.8 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,553.1 | 2,489.5 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 192.2 | 50.0 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 198.4 | 51.6 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 198.4 | 51.6 | 3.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.8 | 330.0 | 3.88× faster |
| vecdot | 3 elements | 495.7 | 127.7 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,396.5 | 4,996.5 | 3.88× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,380.5 | 1,125.3 | 3.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,800.0 | 3.89× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,752.0 | 1,477.5 | 3.89× faster |
| Output reuse: greater equal | 8 × 3, float64 | 385.5 | 99.0 | 3.89× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,942.2 | 755.5 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 688.3 | 176.6 | 3.90× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 490.0 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,299.9 | 1,100.0 | 3.91× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,279.2 | 835.7 | 3.92× faster |
| argmax | 1,024 elements | 1,213.0 | 309.0 | 3.93× faster |
| Output reuse: greater | 8 × 3, float64 | 381.0 | 97.0 | 3.93× faster |
| Output reuse: less | 8 × 3, float64 | 377.2 | 96.0 | 3.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,871.5 | 5,054.8 | 3.93× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,460.0 | 880.0 | 3.93× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 709.8 | 180.5 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,709.4 | 2,459.8 | 3.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 712.5 | 180.5 | 3.95× faster |
| flatnonzero | 3 elements | 777.0 | 196.3 | 3.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 485.0 | 3.96× faster |
| Output reuse: less equal | 8 × 3, float64 | 380.2 | 96.0 | 3.96× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 192.2 | 48.4 | 3.97× faster |
| Output reuse: equal | 8 × 3, float64 | 381.5 | 96.0 | 3.97× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,779.7 | 696.1 | 3.99× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,567.5 | 1,644.0 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 705.5 | 176.6 | 3.99× faster |
| Output reuse: not equal | 8 × 3, float64 | 383.8 | 96.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,599.9 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place mod | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 883.8 | 220.0 | 4.02× faster |
| Array protocol: repr | 1,024 int64 elements | 15,936.5 | 3,962.7 | 4.02× faster |
| identity | 2 × 2 | 1,081.7 | 268.7 | 4.03× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,575.0 | 390.0 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,816.4 | 694.5 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| full like | 3 elements | 693.8 | 171.0 | 4.06× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,575.2 | 8,961.7 | 4.08× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,608.5 | 639.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,899.9 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| integer operator.true divide | 3 elements, int64 | 586.1 | 143.4 | 4.09× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,572.0 | 384.5 | 4.09× faster |
| degrees | 1,024 elements | 1,211.8 | 295.9 | 4.10× faster |
| interp.unordered | 1,024 elements | 42,114.2 | 10,246.8 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 846.8 | 206.0 | 4.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,376.6 | 577.3 | 4.12× faster |
| where | 3 elements | 525.2 | 127.4 | 4.12× faster |
| rad2deg | 1,024 elements | 1,218.8 | 295.2 | 4.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 693.7 | 168.0 | 4.13× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,162.2 | 12,123.5 | 4.14× faster |
| interp | 3 elements | 670.5 | 162.0 | 4.14× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,522.2 | 367.0 | 4.15× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,384.0 | 14,542.0 | 4.15× faster |
| stack | 1,024 elements | 1,970.3 | 473.6 | 4.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 696.1 | 167.2 | 4.16× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,615.7 | 626.8 | 4.17× faster |
| vecdot | 1,024 elements | 930.8 | 223.0 | 4.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,276.2 | 784.8 | 4.17× faster |
| around | 1,024 elements | 895.0 | 214.3 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 858.0 | 205.3 | 4.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,284.8 | 785.9 | 4.18× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,300.0 | 2,700.0 | 4.19× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,998.8 | 477.5 | 4.19× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,016.8 | 9,781.8 | 4.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,271.9 | 302.3 | 4.21× faster |
| cumsum | 1,024 elements | 4,292.0 | 1,013.0 | 4.24× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,987.8 | 468.8 | 4.24× faster |
| hypot | 1,024 elements | 3,047.0 | 717.1 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,388.7 | 796.9 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,386.7 | 795.3 | 4.26× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 568.5 | 133.0 | 4.27× faster |
| full | 3 elements | 543.0 | 127.0 | 4.28× faster |
| Arguments: ones like shape | 8 × 3, float64 | 873.5 | 204.0 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,389.8 | 791.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| searchsorted | 3 elements | 637.3 | 148.7 | 4.29× faster |
| Output reuse: argmax | 8 × 3, float64 | 617.8 | 143.7 | 4.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,445.3 | 801.2 | 4.30× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 143,092.3 | 33,084.0 | 4.33× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 457.7 | 105.7 | 4.33× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 143,598.2 | 33,083.5 | 4.34× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,080.0 | 4.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,599.2 | 598.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 490.2 | 112.5 | 4.36× faster |
| meshgrid | two 32-element vectors | 7,183.5 | 1,645.5 | 4.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 617.0 | 141.3 | 4.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,607.8 | 596.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| integer divide | 1,024 elements, int64 | 1,714.2 | 391.8 | 4.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 760.0 | 173.7 | 4.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,501.2 | 799.2 | 4.38× faster |
| operator.matmul | 3 elements | 525.0 | 119.8 | 4.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,619.0 | 368.7 | 4.39× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 465.8 | 106.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,199.9 | 500.0 | 4.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 370.0 | 4.41× faster |
| repeat | 3 elements | 619.5 | 140.3 | 4.42× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.3 | 285.5 | 4.42× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,997.5 | 451.7 | 4.42× faster |
| integer true divide | 1,024 elements, int64 | 1,733.1 | 391.9 | 4.42× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,790.2 | 25,274.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,379.2 | 762.5 | 4.43× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 680.0 | 153.3 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,650.4 | 596.9 | 4.44× faster |
| Array method: mean | 1,024 elements | 1,648.5 | 371.2 | 4.44× faster |
| round | 1,024 elements | 822.4 | 185.0 | 4.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,780.0 | 400.0 | 4.45× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,689.0 | 10,010.0 | 4.46× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,187.0 | 24,897.2 | 4.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,396.9 | 536.7 | 4.47× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,989.0 | 445.3 | 4.47× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,199.0 | 24,821.3 | 4.48× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 110,429.0 | 24,648.0 | 4.48× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,604.7 | 22,877.0 | 4.49× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 110,994.2 | 24,733.3 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,631.5 | 1,028.5 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,013.3 | 446.9 | 4.51× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,759.5 | 390.0 | 4.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,023.4 | 448.4 | 4.51× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,639.2 | 1,027.0 | 4.52× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 567.2 | 4.52× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,771.5 | 391.7 | 4.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,758.5 | 388.5 | 4.53× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,786.5 | 393.5 | 4.54× faster |
| take | 3 elements | 631.0 | 138.8 | 4.55× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,531.7 | 22,487.3 | 4.56× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,781.2 | 390.5 | 4.56× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,430.0 | 1,190.0 | 4.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 703.1 | 153.9 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 349.9 | 4.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 431.8 | 94.3 | 4.58× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,443.7 | 532.7 | 4.59× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,021.7 | 9,588.7 | 4.59× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,416.8 | 524.3 | 4.61× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,074.2 | 449.2 | 4.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 443.5 | 95.5 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,504.0 | 323.5 | 4.65× faster |
| moveaxis | 16 × 64 | 1,726.0 | 371.2 | 4.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,370.3 | 724.6 | 4.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,520.0 | 1,185.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| moveaxis | 1 × 3 | 1,735.5 | 370.5 | 4.68× faster |
| broadcast shapes | 1,024 elements | 892.0 | 190.2 | 4.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,218.6 | 259.6 | 4.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,845.0 | 5,910.0 | 4.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,093.0 | 443.7 | 4.72× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,090.0 | 6,570.0 | 4.73× faster |
| broadcast shapes | 3 elements | 906.0 | 191.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,799.9 | 800.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,639.1 | 555.5 | 4.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 443.5 | 93.3 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,239.5 | 471.1 | 4.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,109.0 | 443.0 | 4.76× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,733.8 | 364.0 | 4.76× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,355.5 | 284.5 | 4.76× faster |
| ravel multi index | 1,024 elements | 3,704.7 | 776.8 | 4.77× faster |
| ptp | 1,024 elements | 1,732.5 | 363.2 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 62.5 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 298.4 | 62.5 | 4.77× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 444.5 | 93.0 | 4.78× faster |
| hstack | 1,024 elements | 1,547.1 | 321.8 | 4.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.7 | 60.9 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,260.2 | 260.9 | 4.83× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,495.0 | 6,520.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 320.0 | 4.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 958.2 | 197.7 | 4.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,665.5 | 343.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| argmin | 3 elements | 692.3 | 142.5 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 349.9 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 961.3 | 197.7 | 4.86× faster |
| Array method: any | 1,024 elements | 1,282.7 | 263.0 | 4.88× faster |
| broadcast to | 1,024 elements | 1,494.0 | 306.0 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,272.7 | 260.2 | 4.89× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,590.0 | 5,830.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,499.6 | 305.5 | 4.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 460.0 | 4.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,371.9 | 685.9 | 4.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 442.5 | 90.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 649.9 | 4.92× faster |
| 2D vector cross product | pre-existing rows | 347.2 | 70.4 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,557.7 | 518.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,450.0 | 900.0 | 4.94× faster |
| Array method: sum | 3 elements | 412.1 | 83.3 | 4.95× faster |
| broadcast to | 3 elements | 1,507.5 | 304.0 | 4.96× faster |
| argmax | 3 elements | 692.3 | 139.5 | 4.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 444.5 | 89.3 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 100.0 | 5.00× faster |
| indices | 32 × 32 | 2,413.7 | 482.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,390.6 | 277.3 | 5.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,205.0 | 5,020.0 | 5.02× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,929.8 | 384.3 | 5.02× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,687.8 | 32,718.0 | 5.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 435.0 | 5.03× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,912.3 | 379.7 | 5.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,240.0 | 5,010.0 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,270.7 | 251.6 | 5.05× faster |
| Arguments: fromiter count | 512 Python integers | 7,300.0 | 1,440.0 | 5.07× faster |
| inner | 3 elements | 537.5 | 106.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| argsort | 3 elements, non-monotonic | 792.0 | 155.8 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,402.7 | 275.8 | 5.09× faster |
| around | 3 elements | 689.3 | 135.5 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,275.8 | 250.4 | 5.10× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,317.6 | 454.7 | 5.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.1 | 556.3 | 5.13× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 407.5 | 79.3 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 855.5 | 166.4 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,477.5 | 286.7 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 860.5 | 166.4 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,341.8 | 1,032.0 | 5.18× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 3,048.5 | 588.5 | 5.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,545.0 | 1,070.0 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,347.3 | 1,031.2 | 5.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,360.0 | 455.0 | 5.19× faster |
| stack | 3 elements | 1,391.3 | 267.8 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,481.5 | 284.5 | 5.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 420.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,890.0 | 4,960.0 | 5.22× faster |
| sum | 1,024 elements | 1,111.1 | 212.8 | 5.22× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,105.7 | 1,165.2 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,915.0 | 4,945.0 | 5.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,040.0 | 580.0 | 5.24× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,349.0 | 1,210.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| fromiter | 1,024 elements | 14,144.0 | 2,685.5 | 5.27× faster |
| array | 1,024 elements | 20,973.5 | 3,970.3 | 5.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,660.0 | 5,045.0 | 5.28× faster |
| nonzero | 1,024 elements | 2,980.7 | 560.2 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 898.4 | 168.0 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,955.0 | 5,040.0 | 5.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,355.0 | 253.0 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 895.7 | 167.2 | 5.36× faster |
| amax | 1,024 elements | 1,012.5 | 188.9 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,696.9 | 2,551.6 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,699.2 | 2,550.0 | 5.37× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,775.0 | 700.0 | 5.39× faster |
| take | 1,024 elements | 2,479.7 | 459.3 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,699.9 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| amin | 1,024 elements | 1,004.0 | 185.3 | 5.42× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,615.8 | 298.2 | 5.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,016.4 | 556.2 | 5.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,842.2 | 2,552.3 | 5.42× faster |
| fabs | 1,024 elements | 1,568.3 | 289.0 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,843.0 | 2,550.0 | 5.43× faster |
| zeros like | 1,024 elements | 909.8 | 167.5 | 5.43× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,860.5 | 341.7 | 5.44× faster |
| flatnonzero | 1,024 elements | 3,354.2 | 616.0 | 5.45× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,818.5 | 517.0 | 5.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,210.0 | 4,980.0 | 5.46× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,695.0 | 310.0 | 5.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,771.5 | 2,512.5 | 5.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,121.5 | 568.0 | 5.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 549.9 | 100.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,399.9 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,027.7 | 2,002.6 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 145.0 | 5.52× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,878.8 | 1,790.3 | 5.52× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 170.0 | 5.53× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 170.0 | 5.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,495.0 | 4,970.0 | 5.53× faster |
| Output reuse: stack | 8 × 3, float64 | 1,569.0 | 283.5 | 5.53× faster |
| argwhere | 1,024 elements | 4,082.6 | 737.0 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,965.6 | 2,519.5 | 5.54× faster |
| interp | 1,024 elements | 4,829.5 | 870.5 | 5.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,275.0 | 410.0 | 5.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,311.7 | 2,568.0 | 5.57× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,506.1 | 1,703.7 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| unique: return index | 512 elements | 13,150.0 | 2,350.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,599.9 | 1,000.0 | 5.60× faster |
| Output reuse: var | 512 × 3, float64 | 13,324.0 | 2,379.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,341.8 | 2,552.3 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,349.6 | 2,553.5 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,352.7 | 2,552.7 | 5.62× faster |
| Output reuse: amin | 8 × 3, float64 | 1,257.7 | 223.5 | 5.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,177.3 | 564.1 | 5.63× faster |
| Output reuse: amax | 8 × 3, float64 | 1,263.8 | 223.5 | 5.65× faster |
| expand dims | 3 elements | 1,074.0 | 189.8 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,248.4 | 2,512.1 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 873.0 | 153.9 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 950.0 | 5.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,880.0 | 330.0 | 5.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,344.9 | 586.7 | 5.70× faster |
| Output reuse: std | 512 × 3, float64 | 13,859.8 | 2,429.7 | 5.70× faster |
| 3D vector dot product | pre-existing rows | 412.1 | 72.2 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,931.6 | 1,037.5 | 5.72× faster |
| expand dims | 1,024 elements | 1,085.0 | 189.7 | 5.72× faster |
| dot | 3 elements | 413.3 | 72.2 | 5.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,520.0 | 440.0 | 5.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,482.7 | 432.8 | 5.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,300.0 | 400.0 | 5.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,529.3 | 787.3 | 5.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,944.8 | 511.5 | 5.76× faster |
| 2D vector dot product | pre-existing rows | 413.7 | 71.7 | 5.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,520.0 | 610.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| split | 1,024 elements | 4,417.7 | 764.5 | 5.78× faster |
| meshgrid | two 3-element vectors | 6,538.5 | 1,128.0 | 5.80× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 498,468.5 | 85,906.3 | 5.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 893.0 | 153.9 | 5.80× faster |
| Output reuse: stack | 512 × 3, float64 | 4,397.8 | 756.7 | 5.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,614.8 | 2,514.1 | 5.81× faster |
| array split | 1,024 elements | 4,022.5 | 690.5 | 5.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,350.0 | 400.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,455.8 | 586.5 | 5.89× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,565.5 | 16,722.7 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 451.6 | 76.6 | 5.90× faster |
| split | 3 elements | 3,869.3 | 655.7 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 452.3 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 454.7 | 76.6 | 5.94× faster |
| searchsorted | 1,024 elements | 9,435.5 | 1,587.3 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 455.5 | 76.6 | 5.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,500.0 | 2,270.0 | 5.95× faster |
| argmin | 1,024 elements | 1,210.5 | 203.5 | 5.95× faster |
| nansum | 1,024 elements, finite/NaN | 4,483.2 | 753.5 | 5.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,575.0 | 2,280.0 | 5.95× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 452.3 | 75.8 | 5.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,375.0 | 565.0 | 5.97× faster |
| round | 3 elements | 631.0 | 105.6 | 5.98× faster |
| radians | 1,024 elements | 1,210.5 | 202.1 | 5.99× faster |
| deg2rad | 1,024 elements | 1,212.6 | 202.1 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 400.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,019.5 | 169.5 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 75.0 | 6.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,555.0 | 2,250.0 | 6.02× faster |
| array split | 3 elements | 3,441.8 | 570.2 | 6.04× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,897.8 | 1,639.5 | 6.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 390.0 | 6.05× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,183.5 | 3,004.5 | 6.05× faster |
| Array method: mean | 3 elements | 1,446.2 | 238.8 | 6.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,145.0 | 2,330.0 | 6.07× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,035.0 | 2,310.0 | 6.08× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,632.0 | 16,871.0 | 6.08× faster |
| Arguments: std correction | 512 × 3, float64 | 14,170.0 | 2,320.0 | 6.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,370.0 | 1,370.0 | 6.11× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,355.5 | 16,740.7 | 6.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 305.0 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,265.6 | 206.3 | 6.13× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,174.3 | 16,653.7 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,025.5 | 7,155.5 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,093.2 | 177.0 | 6.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 310.0 | 6.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 499.9 | 6.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 380.0 | 6.21× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,826.3 | 2,386.7 | 6.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,460.2 | 557.0 | 6.21× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,288.3 | 16,438.5 | 6.22× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,768.5 | 284.0 | 6.23× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 130.0 | 6.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,202.3 | 510.9 | 6.27× faster |
| bincount | 1,024 elements | 1,561.0 | 248.8 | 6.27× faster |
| random.randint | 1,024 elements | 8,061.2 | 1,283.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,768.3 | 280.5 | 6.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,899.9 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 300.0 | 6.33× faster |
| cumsum | 3 elements | 889.2 | 140.3 | 6.34× faster |
| Arguments: interp period | 8 elements | 6,017.0 | 940.5 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 470.8 | 73.5 | 6.41× faster |
| isneginf | 1,024 elements | 1,342.2 | 209.0 | 6.42× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,171.5 | 25,246.7 | 6.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,650.0 | 410.0 | 6.46× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 170.0 | 6.53× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 480.3 | 73.5 | 6.53× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 560.0 | 6.62× faster |
| ones like | 3 elements | 835.0 | 125.5 | 6.65× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 375.0 | 56.3 | 6.66× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 56.3 | 6.66× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,544.8 | 2,024.2 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| diagflat | 32 elements | 2,757.2 | 410.5 | 6.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,198.4 | 475.0 | 6.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,122.0 | 166.5 | 6.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,573.0 | 528.5 | 6.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,250.0 | 1,215.0 | 6.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 382.8 | 56.2 | 6.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,910.0 | 2,320.0 | 6.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,549.3 | 225.0 | 6.89× faster |
| unique: return index | 8 elements | 2,905.0 | 420.0 | 6.92× faster |
| outer | 3 elements | 1,228.0 | 177.5 | 6.92× faster |
| ones | 3 elements | 588.7 | 85.0 | 6.93× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,301.0 | 186.5 | 6.98× faster |
| Output reuse: radians | 512 × 3, float64 | 1,614.2 | 230.8 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| random.uniform | 3 elements | 1,228.3 | 175.3 | 7.01× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,022.0 | 1,986.5 | 7.06× faster |
| 3D vector squared length | pre-existing rows | 445.8 | 63.0 | 7.08× faster |
| squared length | 3 elements | 445.6 | 62.8 | 7.10× faster |
| mean | 1,024 elements | 1,915.0 | 268.5 | 7.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,171.8 | 163.8 | 7.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 562.7 | 78.5 | 7.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 915.2 | 127.0 | 7.21× faster |
| hstack | 3 elements | 1,008.3 | 139.6 | 7.22× faster |
| 2D vector squared length | pre-existing rows | 451.0 | 62.4 | 7.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,573.0 | 492.6 | 7.25× faster |
| tile | 1,024 elements | 2,262.3 | 311.0 | 7.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 390.0 | 7.28× faster |
| Output reuse: round | 8 × 3, float64 | 593.7 | 81.5 | 7.28× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,228.0 | 168.5 | 7.29× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,862.3 | 255.0 | 7.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,125.5 | 153.8 | 7.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 932.5 | 127.0 | 7.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,589.1 | 351.6 | 7.36× faster |
| any | 3 elements | 1,228.3 | 166.3 | 7.39× faster |
| isneginf | 3 elements | 953.5 | 129.0 | 7.39× faster |
| interp.periodic | 3 elements | 5,992.2 | 809.8 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,727.5 | 6,583.5 | 7.40× faster |
| prod | 3 elements | 924.3 | 124.8 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,779.5 | 3,984.7 | 7.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 700.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| clip | 3 elements | 1,250.6 | 166.0 | 7.53× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,307.8 | 172.8 | 7.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 140.0 | 7.64× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,129.2 | 147.5 | 7.66× faster |
| cumprod | 3 elements | 849.7 | 110.8 | 7.67× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 310,410.5 | 40,426.0 | 7.68× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,020.0 | 390.0 | 7.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| diagflat | 3 elements | 2,440.7 | 314.8 | 7.75× faster |
| ptp | 3 elements | 1,512.5 | 194.5 | 7.78× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,500.0 | 1,600.0 | 7.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 891.7 | 114.0 | 7.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 906.0 | 115.8 | 7.82× faster |
| var | 1,024 elements | 5,774.8 | 735.2 | 7.85× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,319.5 | 167.8 | 7.86× faster |
| linspace: dtype=int64 | 8 samples | 3,385.0 | 430.0 | 7.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,094.8 | 138.7 | 7.89× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,690.0 | 340.0 | 7.91× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,247.0 | 157.5 | 7.92× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 939.0 | 118.5 | 7.92× faster |
| std | 1,024 elements | 6,131.7 | 772.0 | 7.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,119.5 | 140.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,599.9 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.9 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,621.5 | 1,327.2 | 8.00× faster |
| linspace: dtype=float64 | 8 samples | 2,970.0 | 370.0 | 8.03× faster |
| zeros like | 3 elements | 739.1 | 91.6 | 8.07× faster |
| isposinf | 1,024 elements | 1,700.5 | 210.0 | 8.10× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 330.0 | 8.15× faster |
| Arguments: unique options | 512 elements | 20,865.0 | 2,545.0 | 8.20× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,378.0 | 288.7 | 8.24× faster |
| indices | 2 × 2 | 1,679.7 | 203.7 | 8.25× faster |
| Output reuse: any | 8 × 3, float64 | 1,161.5 | 140.5 | 8.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,325.0 | 2,570.0 | 8.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,450.0 | 1,500.0 | 8.30× faster |
| Array method: all | 3 elements | 685.0 | 82.0 | 8.35× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 272.3 | 8.41× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 138.7 | 8.41× faster |
| sum | 128 values, packed bool | 1,290.2 | 151.5 | 8.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 150.0 | 8.53× faster |
| linspace: dtype=bool | 8 samples | 3,160.0 | 370.0 | 8.54× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,370.0 | 160.0 | 8.56× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 550.0 | 8.64× faster |
| Output reuse: take | 8 × 3, float64 | 1,022.3 | 118.0 | 8.66× faster |
| amax | 3 elements | 888.3 | 101.5 | 8.75× faster |
| amin | 3 elements | 884.9 | 100.8 | 8.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,651.3 | 187.0 | 8.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,450.0 | 1,520.0 | 8.85× faster |
| squared length | 16,384 values, stepped bool | 5,090.0 | 570.3 | 8.93× faster |
| isposinf | 3 elements | 1,158.5 | 129.5 | 8.95× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,599.5 | 178.7 | 8.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| linspace: retstep=True | 8 samples | 2,745.0 | 300.0 | 9.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,098.8 | 120.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,703.1 | 185.2 | 9.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,899.9 | 749.9 | 9.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,712.1 | 185.9 | 9.21× faster |
| linspace: endpoint=False | 8 samples | 2,550.0 | 275.0 | 9.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,453.0 | 372.2 | 9.28× faster |
| linspace | 1,024 elements | 3,331.9 | 355.3 | 9.38× faster |
| sum | 3 elements | 913.9 | 97.3 | 9.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,699.9 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| squared distance | 3 elements | 713.4 | 75.2 | 9.49× faster |
| 3D vector squared distance | pre-existing rows | 715.7 | 75.2 | 9.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| roll | 1,024 elements | 3,999.3 | 417.5 | 9.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,799.9 | 700.0 | 9.71× faster |
| Output reuse: any | 512 × 3, float64 | 4,290.3 | 441.2 | 9.72× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,156.5 | 118.8 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 700.0 | 9.79× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,759.3 | 178.2 | 9.87× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,370.0 | 240.0 | 9.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,270.0 | 128.2 | 9.91× faster |
| 2D vector squared distance | pre-existing rows | 720.4 | 72.4 | 9.95× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,390.0 | 240.0 | 9.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,999.9 | 200.0 | 10.00× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,353.7 | 135.3 | 10.01× faster |
| 3D vector distance | pre-existing rows | 1,138.8 | 113.6 | 10.02× faster |
| any | 1,024 elements | 1,705.5 | 168.8 | 10.10× faster |
| distance | 3 elements | 1,139.2 | 112.6 | 10.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 335.0 | 10.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,068.7 | 204.0 | 10.14× faster |
| 2D vector distance | pre-existing rows | 1,144.6 | 111.6 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,762.3 | 169.7 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,299.9 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 700.0 | 10.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,690.6 | 161.7 | 10.46× faster |
| linalg.norm | 3 elements | 817.2 | 78.1 | 10.46× faster |
| all | 3 elements | 1,106.8 | 105.5 | 10.49× faster |
| 3D vector length (norm) | pre-existing rows | 819.0 | 77.9 | 10.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,205.0 | 780.0 | 10.52× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,752.0 | 166.5 | 10.52× faster |
| Output reuse: all | 512 × 3, float64 | 4,634.3 | 439.8 | 10.54× faster |
| random.randint | 3 elements | 2,465.5 | 233.2 | 10.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,695.0 | 2,500.0 | 10.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,752.0 | 163.7 | 10.70× faster |
| determinant | 3 × 3 | 1,467.6 | 137.0 | 10.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,720.0 | 2,490.0 | 10.73× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,741.5 | 161.8 | 10.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 250.0 | 10.80× faster |
| 2D vector length (norm) | pre-existing rows | 823.0 | 76.1 | 10.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,755.0 | 1,170.0 | 10.90× faster |
| linalg.det | 3 × 3 | 1,503.8 | 137.2 | 10.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,090.0 | 2,440.0 | 11.10× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,391.0 | 125.0 | 11.13× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,080.0 | 2,430.0 | 11.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 874.0 | 77.8 | 11.23× faster |
| mean | 3 elements | 1,698.8 | 151.0 | 11.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,505.0 | 1,110.0 | 11.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,695.0 | 1,120.0 | 11.33× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,082.2 | 443.2 | 11.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.2 | 198.4 | 11.55× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,762.0 | 1,100.0 | 11.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 196.9 | 11.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 300.0 | 11.83× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,590.8 | 134.2 | 11.85× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 140.0 | 11.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,395.0 | 1,110.0 | 12.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 300.0 | 12.17× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,434.0 | 938.3 | 12.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,001.2 | 163.3 | 12.25× faster |
| tile | 3 elements | 1,754.5 | 143.0 | 12.27× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,859.3 | 229.8 | 12.44× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,865.0 | 1,980.0 | 12.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,030.0 | 1,970.0 | 12.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,939.8 | 152.3 | 12.74× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,116.0 | 165.7 | 12.77× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 107,182.0 | 8,338.5 | 12.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,176.6 | 169.1 | 12.87× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,040.0 | 930.0 | 12.95× faster |
| argwhere | 3 elements | 1,413.2 | 108.7 | 13.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,882.5 | 143.2 | 13.15× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 207,189.5 | 15,691.0 | 13.20× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,535.0 | 1,920.0 | 13.30× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,275.4 | 168.3 | 13.52× faster |
| Output reuse: mean | 8 × 3, float64 | 2,284.5 | 168.5 | 13.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,785.0 | 1,900.0 | 13.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.1 | 500.0 | 13.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,050.0 | 150.0 | 13.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,899.9 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.1 | 500.0 | 13.80× faster |
| nanmax | 3 elements, finite/NaN | 1,778.3 | 127.3 | 13.97× faster |
| unique: return counts | 8 elements | 5,060.0 | 360.0 | 14.06× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,095.5 | 77.8 | 14.08× faster |
| nanmin | 3 elements, finite/NaN | 1,761.8 | 124.0 | 14.21× faster |
| roll | 3 elements | 3,632.7 | 254.8 | 14.26× faster |
| normalize | 3 elements | 1,298.8 | 90.2 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.1 | 500.0 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 500.0 | 14.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 500.0 | 14.50× faster |
| 3D vector normalization | pre-existing rows | 1,306.3 | 90.0 | 14.51× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,850.0 | 400.0 | 14.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,750.0 | 595.0 | 14.71× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,100.7 | 3,730.7 | 14.77× faster |
| linspace | 3 elements | 2,635.5 | 178.2 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,314.6 | 87.9 | 14.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,427.0 | 161.7 | 15.01× faster |
| random.seed | seed value | 1,444.5 | 96.2 | 15.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 1,970.0 | 15.05× faster |
| Output reuse: var | 8 × 3, float64 | 5,463.5 | 362.8 | 15.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,330.0 | 1,910.0 | 15.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,338.0 | 460.3 | 15.94× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,696.8 | 167.5 | 16.10× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,499.9 | 400.0 | 16.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,600.0 | 400.0 | 16.50× faster |
| Array protocol: contains | 3 int64 elements | 987.5 | 59.6 | 16.57× faster |
| Output reuse: std | 8 × 3, float64 | 5,879.5 | 352.7 | 16.67× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,380.0 | 1,980.0 | 16.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,571.1 | 152.3 | 16.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,600.0 | 450.0 | 16.89× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,640.0 | 1,910.0 | 17.61× faster |
| Arguments: unique equal nan | 8 elements | 4,774.5 | 263.5 | 18.12× faster |
| nansum | 3 elements, finite/NaN | 2,346.8 | 128.2 | 18.31× faster |
| Arguments: unique options | 8 elements | 8,349.3 | 446.8 | 18.69× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,050.5 | 210.5 | 19.24× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,523.7 | 283.0 | 19.52× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,899.8 | 197.0 | 19.80× faster |
| Arguments: var correction | 8 × 3, float64 | 5,486.3 | 276.3 | 19.86× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,505.2 | 123.3 | 20.32× faster |
| sum | 16,384 values, packed bool | 5,878.7 | 276.5 | 21.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,468.8 | 245.3 | 22.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,060.7 | 799.3 | 22.60× faster |
| unique: return counts | 512 elements | 7,475.0 | 325.0 | 23.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,911.5 | 256.0 | 23.09× faster |
| Arguments: std correction | 8 × 3, float64 | 5,821.0 | 249.3 | 23.35× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,792.3 | 247.0 | 23.45× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,819.8 | 933.2 | 25.52× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,469.3 | 442.8 | 25.90× faster |
| unique | 3 elements | 5,000.0 | 165.4 | 30.23× faster |
| unique | 1,024 elements | 12,426.5 | 405.2 | 30.67× faster |
| std | 3 elements | 5,296.3 | 160.8 | 32.94× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,482.5 | 528.0 | 33.11× faster |
| isclose | 3 elements | 8,463.5 | 250.5 | 33.79× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,935.0 | 5,300.0 | 35.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,335.0 | 550.0 | 36.97× faster |
| unique: axis=0, return index | 8 × 2 | 14,565.0 | 390.0 | 37.35× faster |
| unique: axis=0, return counts | 512 × 2 | 136,515.0 | 3,620.0 | 37.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,600.0 | 3,950.0 | 38.89× faster |
| var | 3 elements | 4,983.5 | 127.5 | 39.09× faster |
| unique: axis=0, return index | 512 × 2 | 145,775.0 | 3,570.0 | 40.83× faster |
| unique: axis=0, return counts | 8 × 2 | 16,410.0 | 390.0 | 42.08× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 67,282.2 | 1,495.3 | 45.00× faster |
| allclose | 3 elements | 9,729.0 | 180.7 | 53.84× faster |
| 3D vector cross product | pre-existing rows | 10,089.0 | 94.6 | 106.65× faster |
| cross | 3 elements | 10,132.5 | 94.5 | 107.22× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,169.7 | 193.8 | 109.23× faster |
| Array protocol: repr | 3 int64 elements | 11,336.0 | 86.3 | 131.36× faster |
| coplanar | 4 points | 12,659.0 | 67.0 | 188.94× faster |
| coplanar | 1,024 points | 798,920.8 | 998.8 | 799.88× faster |
| get vector math | Python setting | — | 54.8 | — |
| set vector math | Python setting | — | 52.8 | — |
| vector math | Python setting | — | 840.7 | — |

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
