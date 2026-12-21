# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-21 11:01 MST on **imac.local**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2393/2437**
Output reuse at or above 2.0× NumPy: **524/620**
Median nvarray vs NumPy: **3.57× faster** · Average nvarray vs NumPy: **5.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,702.0 | 7,217.1 | 2.67× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,702.8 | 7,215.3 | 2.67× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 199,533.3 | 366,251.2 | 1.84× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 200,722.3 | 342,678.8 | 1.71× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,425.0 | 5,609.8 | 1.64× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 172,797.0 | 281,079.4 | 1.63× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.9 | 4,248.2 | 1.56× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,711.1 | 4,231.6 | 1.56× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 197,575.4 | 306,165.5 | 1.55× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 576.8 | 859.5 | 1.49× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 583.7 | 869.6 | 1.49× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 575.5 | 851.4 | 1.48× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,527.6 | 5,216.7 | 1.48× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 152,090.1 | 223,649.4 | 1.47× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,709.3 | 3,765.6 | 1.39× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 152,223.6 | 207,740.0 | 1.36× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 190,617.4 | 252,600.8 | 1.33× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,526.1 | 4,639.6 | 1.32× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,749.0 | 3,517.9 | 1.28× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,422.5 | 4,310.1 | 1.26× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 163,760.8 | 195,325.7 | 1.19× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,751.1 | 10,309.2 | 1.18× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 312,253.4 | 363,393.2 | 1.16× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,806.9 | 3,223.1 | 1.15× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 283,862.8 | 323,712.5 | 1.14× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 568.8 | 633.9 | 1.11× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 569.2 | 634.3 | 1.11× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,136.6 | 9,880.9 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 680.7 | 735.0 | 1.08× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,732.7 | 3,934.8 | 1.05× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 669.8 | 700.8 | 1.05× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 682.3 | 710.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 689.0 | 716.1 | 1.04× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,991.6 | 3,094.9 | 1.03× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,950.5 | 10,233.4 | 1.03× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 5,375.7 | 5,502.1 | 1.02× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 225,490.7 | 229,763.9 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,675.7 | 7,783.1 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,675.9 | 7,782.8 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.5 | 60.3 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 60.1 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,208.5 | 13,250.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 38.1 | 38.1 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,139.8 | 5,131.3 | 1.00× faster |
| minimum | 512 × 1, float64 | 416.4 | 415.4 | 1.00× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,963.0 | 9,930.4 | 1.00× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,012.9 | 8,978.0 | 1.00× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,990.1 | 8,945.6 | 1.00× faster |
| minimum | 35,937 × 1, float64 | 9,646.3 | 9,587.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,700.6 | 6,640.4 | 1.01× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 674.2 | 668.0 | 1.01× faster |
| asarray | 1,024 elements | 60.7 | 60.1 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 12,167.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 11,708.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,834.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,167.0 | 1.01× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 675.0 | 666.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,634.8 | 10,462.4 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.5 | 21,875.0 | 1.02× faster |
| asarray | 3 elements | 61.1 | 59.9 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,038.9 | 11,801.6 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,917.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,607.6 | 6,465.3 | 1.02× faster |
| arcsinh | 1,024 elements | 7,266.7 | 7,095.3 | 1.02× faster |
| arcsin | 1,024 elements | 4,516.8 | 4,400.2 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 13,208.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 212.7 | 207.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 11,750.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,167.6 | 5,996.9 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,083.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,729.5 | 12,334.0 | 1.03× faster |
| arctan2 | 1,024 elements | 6,912.4 | 6,696.9 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 10,000.0 | 1.04× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 687.0 | 662.4 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 9,229.0 | 1.04× faster |
| log1p | 1,024 elements | 4,589.6 | 4,419.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,427.3 | 5,225.3 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 9,959.0 | 1.04× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 688.1 | 660.8 | 1.04× faster |
| Array method: reshape | 1,024 elements | 144.4 | 138.6 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 8,959.0 | 8,583.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,208.0 | 8,812.5 | 1.04× faster |
| arccos | 1,024 elements | 4,172.3 | 3,976.1 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 204.0 | 194.3 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,781.4 | 5,492.0 | 1.05× faster |
| tan | 1,024 elements | 3,559.5 | 3,374.3 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,500.0 | 7,083.0 | 1.06× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,323.9 | 9,700.7 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,229.5 | 8,667.0 | 1.06× faster |
| sinh | 1,024 elements | 3,501.2 | 3,278.9 | 1.07× faster |
| arctan | 1,024 elements | 3,989.1 | 3,729.2 | 1.07× faster |
| Array method: tobytes | 3 elements | 83.6 | 77.9 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,916.7 | 3,649.0 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,146.9 | 4,776.0 | 1.08× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,884.3 | 3,599.2 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,699.3 | 4,329.2 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,656.1 | 4,286.5 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,458.5 | 8,666.5 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,655.1 | 4,264.5 | 1.09× faster |
| log10 | 1,024 elements | 3,577.4 | 3,271.4 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,291.0 | 6,667.0 | 1.09× faster |
| exp | 1,024 elements | 2,756.6 | 2,518.1 | 1.09× faster |
| Array method: transpose | 1,024 elements | 143.9 | 130.8 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,475.6 | 4,063.5 | 1.10× faster |
| log2 | 1,024 elements | 3,307.1 | 3,000.5 | 1.10× faster |
| Array method: tolist | 3 elements | 110.6 | 100.1 | 1.10× faster |
| log | 1,024 elements | 3,251.7 | 2,942.7 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,479.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,893.3 | 10,711.2 | 1.11× faster |
| expm1 | 1,024 elements | 3,235.8 | 2,912.3 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,968.1 | 1,768.7 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,716.9 | 3,305.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,857.9 | 60,220.2 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,702.7 | 46,697.3 | 1.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 812.5 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,979.3 | 1,751.6 | 1.13× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,266.6 | 5,544.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,754.4 | 53,485.2 | 1.14× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,560.4 | 3,132.5 | 1.14× faster |
| sin | 1,024 elements | 2,766.6 | 2,430.8 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,416.5 | 1.15× faster |
| Array method: transpose | 3 elements | 151.7 | 131.7 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| cos | 1,024 elements | 2,847.3 | 2,458.2 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,775.0 | 1,525.0 | 1.16× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,739.6 | 5,769.2 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,635.6 | 38,149.2 | 1.17× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,199.1 | 8,693.4 | 1.17× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,214.2 | 8,697.8 | 1.17× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 644,661.9 | 548,954.9 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 458.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.3 | 1,053.0 | 1.18× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,100.0 | 15,955.5 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.5 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 110.4 | 91.7 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,333.0 | 1.20× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,720.3 | 3,081.9 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.7 | 82.7 | 1.22× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 107,676.8 | 88,362.8 | 1.22× faster |
| Array method: reshape | 3 elements | 144.3 | 117.8 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,099.1 | 87,960.7 | 1.23× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,853.7 | 11,206.5 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 102.3 | 82.7 | 1.24× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,129.4 | 8,146.7 | 1.24× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,087.4 | 2,467.9 | 1.25× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,005.4 | 11,145.9 | 1.26× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,562.0 | 2,834.5 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,565.9 | 2,781.6 | 1.28× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,315.8 | 4,146.6 | 1.28× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,420.7 | 4,187.4 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.7 | 133.4 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.5 | 101.1 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 710.5 | 533.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 364.0 | 272.0 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 109.2 | 81.5 | 1.34× faster |
| Array method: ravel | 3 elements | 97.2 | 71.6 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,421.9 | 6,193.6 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,480.3 | 1,078.7 | 1.37× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,553.3 | 2,585.0 | 1.37× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,632.2 | 6,215.4 | 1.39× faster |
| float64 | scalar 1,024 | 86.0 | 61.9 | 1.39× faster |
| float64 | scalar 3 | 86.5 | 62.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 833.5 | 1.40× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,885.2 | 4,198.9 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,646.8 | 6,154.0 | 1.41× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,803.4 | 7,657.9 | 1.41× faster |
| zeros | 1,024 elements | 247.3 | 175.0 | 1.41× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,946.6 | 4,200.8 | 1.42× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,992.6 | 4,175.5 | 1.44× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,978.2 | 7,648.8 | 1.44× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,935.6 | 4,130.4 | 1.44× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,768.7 | 6,100.7 | 1.44× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 298.4 | 206.8 | 1.44× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,558.4 | 5,922.6 | 1.45× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,225.3 | 4,260.1 | 1.46× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,690.1 | 5,938.9 | 1.46× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,712.3 | 5,949.9 | 1.46× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,102.2 | 4,159.9 | 1.47× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,105.3 | 4,146.9 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,621.9 | 1,101.2 | 1.47× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,710.1 | 5,908.7 | 1.47× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,712.4 | 5,896.8 | 1.48× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,802.1 | 5,946.0 | 1.48× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,929.0 | 6,025.4 | 1.48× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,802.0 | 5,932.7 | 1.48× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,112.5 | 4,105.6 | 1.49× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 298.7 | 200.0 | 1.49× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,782.2 | 5,874.8 | 1.49× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,781.6 | 5,843.8 | 1.50× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,887.6 | 5,906.5 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,863.2 | 5,889.5 | 1.50× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,865.3 | 5,882.9 | 1.51× faster |
| sqrt | 1,024 elements | 593.4 | 393.2 | 1.51× faster |
| nvarray | 1,024 elements | 239.4 | 158.1 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,399.5 | 922.0 | 1.52× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 277.6 | 182.6 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,658.5 | 1,082.2 | 1.53× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 284.9 | 183.5 | 1.55× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,566.5 | 7,862.0 | 1.60× faster |
| iterable | 3 elements | 93.2 | 58.1 | 1.60× faster |
| iterable | 1,024 elements | 93.4 | 58.1 | 1.61× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 277.7 | 172.4 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 268.4 | 166.1 | 1.62× faster |
| sqrt out **Below 2.0×** | 512 elements | 431.2 | 266.7 | 1.62× faster |
| maximum | 1,024 elements | 496.2 | 305.5 | 1.62× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.9 | 156.9 | 1.64× faster |
| empty | 1,024 elements | 142.3 | 86.9 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 854.5 | 520.5 | 1.64× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,390.8 | 3,270.4 | 1.65× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,129.4 | 6,736.1 | 1.65× faster |
| minimum | 1,024 elements | 496.6 | 300.3 | 1.65× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.3 | 162.1 | 1.66× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,490.1 | 3,304.3 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| nvarray | 3 elements | 123.1 | 73.7 | 1.67× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.5 | 161.3 | 1.67× faster |
| zeros | 3 elements | 123.1 | 73.6 | 1.67× faster |
| empty | 3 elements | 117.5 | 70.2 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 416.0 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,338.4 | 778.5 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 604.5 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,480.9 | 1,429.2 | 1.74× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,296.4 | 2,472.5 | 1.74× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.5 | 417.0 | 1.75× faster |
| Array method: copy | 1,024 elements | 338.3 | 192.8 | 1.75× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 989.1 | 561.6 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.2 | 165.7 | 1.76× faster |
| frombuffer.writable | 3 elements | 147.5 | 83.6 | 1.76× faster |
| Array method: flatten | 1,024 elements | 343.3 | 193.6 | 1.77× faster |
| sin out **Below 2.0×** | 8 elements | 268.8 | 150.0 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 529.1 | 295.1 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| bitwise and | 1,024 elements | 447.6 | 246.7 | 1.81× faster |
| bitwise or | 1,024 elements | 447.9 | 246.8 | 1.81× faster |
| bitwise xor | 1,024 elements | 448.0 | 246.6 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 152.9 | 83.7 | 1.83× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 379.9 | 207.2 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,166.0 | 1.84× faster |
| concatenate | 1,024 elements | 700.4 | 379.8 | 1.84× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,048.7 | 1,107.1 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 390.2 | 210.7 | 1.85× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 13,179.6 | 7,054.5 | 1.87× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,483.1 | 2,909.4 | 1.88× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,956.2 | 32,305.1 | 1.89× faster |
| add | 1,024 elements | 452.4 | 239.3 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 375.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.5 | 417.0 | 1.90× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,070.7 | 51,476.9 | 1.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 462.9 | 242.5 | 1.91× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,362.5 | 1,237.6 | 1.91× faster |
| true divide | 1,024 elements | 480.0 | 251.1 | 1.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.8 | 242.5 | 1.91× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 829.2 | 433.4 | 1.91× faster |
| right shift | 1,024 elements | 489.1 | 255.0 | 1.92× faster |
| divide | 1,024 elements | 482.9 | 251.2 | 1.92× faster |
| arcsinh | 3 elements | 258.2 | 134.2 | 1.92× faster |
| subtract | 1,024 elements | 451.0 | 234.4 | 1.92× faster |
| operator.xor | 1,024 elements | 467.7 | 242.1 | 1.93× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.2 | 312.5 | 1.93× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 392.6 | 203.0 | 1.93× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 389.4 | 200.9 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.6 | 150.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,270.5 | 1,167.0 | 1.95× faster |
| left shift | 1,024 elements | 456.9 | 234.8 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.2 | 148.6 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 748.5 | 383.8 | 1.95× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,510.0 | 2,822.4 | 1.95× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,375.6 | 1,729.0 | 1.95× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,500.0 | 2,816.7 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.0 | 431.0 | 1.95× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 392.0 | 200.1 | 1.96× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.4 | 158.3 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 866.3 | 441.6 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,125.0 | 1.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 868.7 | 442.0 | 1.97× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 769.1 | 389.3 | 1.98× faster |
| size | 3 elements | 145.8 | 73.7 | 1.98× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 383.2 | 193.2 | 1.98× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 772.0 | 387.8 | 1.99× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 413.3 | 207.6 | 1.99× faster |
| square | 1,024 elements | 399.2 | 200.5 | 1.99× faster |
| size | 1,024 elements | 146.4 | 73.5 | 1.99× faster |
| ndim | 1,024 elements | 120.0 | 60.2 | 1.99× faster |
| arcsin | 3 elements | 247.7 | 124.2 | 1.99× faster |
| ndim | 3 elements | 120.2 | 60.2 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,084.0 | 2.00× faster |
| operator.right shift | 1,024 elements | 504.9 | 252.6 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.6 | 365.6 | 2.00× faster |
| Output reuse: divide | 512 × 3, float64 | 631.3 | 314.7 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 728.2 | 362.5 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,577.1 | 783.9 | 2.01× faster |
| Arguments: empty like shape | 8 × 3, float64 | 266.7 | 132.5 | 2.01× faster |
| Output reuse: ceil | 512 × 3, float64 | 391.6 | 194.2 | 2.02× faster |
| Output reuse: cos | 8 × 3, float64 | 265.2 | 131.2 | 2.02× faster |
| Output reuse: negative | 512 × 3, float64 | 386.4 | 191.0 | 2.02× faster |
| Array method: flatten | 3 elements | 172.6 | 85.3 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,362.5 | 2,154.2 | 2.03× faster |
| Output reuse: tan | 8 × 3, float64 | 276.0 | 136.0 | 2.03× faster |
| operator.left shift | 1,024 elements | 474.0 | 232.7 | 2.04× faster |
| sinh | 3 elements | 246.1 | 120.8 | 2.04× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 317.6 | 155.8 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 987.3 | 483.8 | 2.04× faster |
| frombuffer | 3 elements | 165.8 | 81.1 | 2.04× faster |
| Output reuse: add | 512 × 3, float64 | 551.8 | 269.7 | 2.05× faster |
| divmod | 1,024 elements | 5,209.4 | 2,537.3 | 2.05× faster |
| integer absolute | 1,024 elements, int64 | 400.9 | 195.1 | 2.05× faster |
| invert | 1,024 elements | 399.3 | 194.3 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 259.8 | 126.4 | 2.06× faster |
| log10 | 3 elements | 245.6 | 119.4 | 2.06× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,059.4 | 1,486.6 | 2.06× faster |
| abs | 1,024 elements | 403.4 | 196.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,770.5 | 2,312.5 | 2.06× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 850.8 | 412.3 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 405.7 | 196.6 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,584.3 | 767.3 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 293.0 | 141.9 | 2.06× faster |
| log1p | 3 elements | 249.9 | 120.8 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 759.1 | 366.9 | 2.07× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,354.2 | 1,137.6 | 2.07× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 318.6 | 153.8 | 2.07× faster |
| frombuffer | 1,024 elements | 165.1 | 79.6 | 2.07× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 284.0 | 136.9 | 2.07× faster |
| bitwise not | 1,024 elements | 400.8 | 193.2 | 2.07× faster |
| arctan | 3 elements | 247.7 | 119.4 | 2.07× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 317.5 | 152.7 | 2.08× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 158.3 | 2.08× faster |
| Array method: copy | 3 elements | 171.2 | 82.3 | 2.08× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 365.1 | 175.4 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 887.2 | 426.1 | 2.08× faster |
| log2 | 3 elements | 246.1 | 118.1 | 2.08× faster |
| trunc | 1,024 elements | 414.9 | 199.1 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,640.8 | 786.8 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 490.3 | 234.8 | 2.09× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 290.6 | 139.1 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 318.3 | 152.1 | 2.09× faster |
| expm1 | 3 elements | 245.9 | 117.5 | 2.09× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 319.4 | 152.0 | 2.10× faster |
| absolute | 1,024 elements | 408.0 | 194.1 | 2.10× faster |
| multiply | 1,024 elements | 455.0 | 216.4 | 2.10× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 290.2 | 138.0 | 2.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,655.2 | 786.8 | 2.10× faster |
| sqrt out | 8 elements | 245.8 | 116.7 | 2.11× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 293.0 | 139.0 | 2.11× faster |
| integer abs | 1,024 elements, int64 | 402.2 | 190.8 | 2.11× faster |
| rint | 1,024 elements | 404.4 | 191.7 | 2.11× faster |
| reshape | 1,024 elements | 412.3 | 195.4 | 2.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.6 | 105.9 | 2.11× faster |
| integer positive | 1,024 elements, int64 | 399.7 | 189.3 | 2.11× faster |
| log | 3 elements | 246.5 | 116.5 | 2.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,572.0 | 1,688.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 721.7 | 341.0 | 2.12× faster |
| bitwise invert | 1,024 elements | 400.7 | 189.1 | 2.12× faster |
| arctan2 | 3 elements | 263.4 | 124.3 | 2.12× faster |
| exp | 3 elements | 243.9 | 115.0 | 2.12× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 315,430.9 | 148,682.4 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 723.0 | 338.7 | 2.13× faster |
| integer subtract | 1,024 elements, int64 | 445.6 | 208.3 | 2.14× faster |
| arange | 1,024 elements | 427.2 | 198.9 | 2.15× faster |
| Array method: astype | 3 elements | 211.7 | 98.5 | 2.15× faster |
| floor | 1,024 elements | 400.2 | 186.1 | 2.15× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,657.1 | 10,997.1 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 782.7 | 363.8 | 2.15× faster |
| empty like | 3 elements | 184.2 | 85.5 | 2.15× faster |
| Output reuse: floor divide | 8 × 3, float64 | 477.0 | 219.9 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,333.0 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 723.6 | 333.1 | 2.17× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 329.3 | 151.5 | 2.17× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 333.6 | 153.4 | 2.17× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 323.3 | 148.5 | 2.18× faster |
| Array protocol: unpickle | 3 int64 elements | 1,911.9 | 877.4 | 2.18× faster |
| negative | 1,024 elements | 406.0 | 186.1 | 2.18× faster |
| integer add | 1,024 elements, int64 | 466.1 | 213.3 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 927.1 | 424.1 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 954.1 | 436.4 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 204.0 | 93.3 | 2.19× faster |
| Output reuse: subtract | 512 × 3, float64 | 551.1 | 252.0 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 793.1 | 362.6 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 552.4 | 252.2 | 2.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 350.7 | 160.1 | 2.19× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 325.3 | 148.5 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 727.9 | 331.9 | 2.19× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 359.6 | 163.9 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,792.0 | 4,458.0 | 2.20× faster |
| Output reuse: sum | 512 × 3, float64 | 4,183.5 | 1,904.6 | 2.20× faster |
| isinf | 1,024 elements | 383.4 | 174.1 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.5 | 4,458.0 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,120.8 | 960.4 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 702.8 | 318.2 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 321.4 | 145.2 | 2.21× faster |
| fmax | 1,024 elements | 510.7 | 230.6 | 2.21× faster |
| fmin | 1,024 elements | 510.5 | 230.3 | 2.22× faster |
| ceil | 1,024 elements | 408.0 | 184.0 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,310.2 | 6,449.0 | 2.22× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 437,705.3 | 197,239.3 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 1,333.0 | 2.22× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 333.3 | 150.0 | 2.22× faster |
| isnan | 1,024 elements | 387.4 | 174.2 | 2.22× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.2 | 137.5 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 265.1 | 118.8 | 2.23× faster |
| copy | 1,024 elements | 443.3 | 198.6 | 2.23× faster |
| integer maximum | 1,024 elements, int64 | 507.7 | 227.3 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 513.8 | 230.0 | 2.23× faster |
| integer minimum | 1,024 elements, int64 | 507.6 | 227.2 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,044.4 | 1,361.7 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,521.0 | 4,250.0 | 2.24× faster |
| integer less | 1,024 elements, int64 | 428.6 | 191.2 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 458.9 | 204.7 | 2.24× faster |
| integer equal | 1,024 elements, int64 | 429.0 | 191.3 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.3 | 329.6 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 428.7 | 191.1 | 2.24× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 101,980.2 | 45,374.9 | 2.25× faster |
| integer greater | 1,024 elements, int64 | 431.9 | 192.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 571.3 | 253.9 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.6 | 2.25× faster |
| integer operator.negative | 1,024 elements, int64 | 414.7 | 184.1 | 2.25× faster |
| integer greater equal | 1,024 elements, int64 | 431.9 | 191.7 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 223.3 | 99.1 | 2.25× faster |
| random.rand | 1,024 elements | 3,792.1 | 1,682.7 | 2.25× faster |
| shape | 1,024 elements | 134.5 | 59.6 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,208.5 | 2.26× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 573.4 | 253.9 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,708.5 | 2,083.0 | 2.26× faster |
| arccos | 3 elements | 233.4 | 103.2 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 289.5 | 127.8 | 2.27× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 359.8 | 158.4 | 2.27× faster |
| atleast 1d | 1,024 elements | 163.6 | 72.0 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 734.9 | 323.1 | 2.27× faster |
| shape | 3 elements | 134.7 | 59.2 | 2.28× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 359.2 | 157.8 | 2.28× faster |
| Column-major output: add | 16 × 8, int64, transposed | 360.7 | 158.4 | 2.28× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 377.1 | 165.6 | 2.28× faster |
| concatenate | 3 elements | 398.9 | 175.1 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 359.1 | 157.6 | 2.28× faster |
| atleast 1d | 3 elements | 163.7 | 71.8 | 2.28× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 360.5 | 158.0 | 2.28× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 360.0 | 157.7 | 2.28× faster |
| integer operator.positive | 1,024 elements, int64 | 416.3 | 182.2 | 2.28× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 359.3 | 157.1 | 2.29× faster |
| cos | 3 elements | 234.0 | 102.3 | 2.29× faster |
| tan | 3 elements | 234.2 | 102.3 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 438.7 | 191.5 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 929.5 | 405.6 | 2.29× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 359.8 | 157.0 | 2.29× faster |
| sin | 3 elements | 233.8 | 102.0 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 374.6 | 163.3 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 965.8 | 420.7 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 726.9 | 316.6 | 2.30× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 358.9 | 156.3 | 2.30× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 388.7 | 169.2 | 2.30× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 362.6 | 157.8 | 2.30× faster |
| Column-major output: add | 16 × 8, float64, transposed | 370.5 | 161.0 | 2.30× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 346.1 | 150.3 | 2.30× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 548.1 | 238.0 | 2.30× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 365.8 | 158.4 | 2.31× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.6 | 179.5 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 728.4 | 314.8 | 2.31× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,704.6 | 6,784.7 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,250.0 | 2.32× faster |
| operator.floordiv | 1,024 elements | 1,579.9 | 681.8 | 2.32× faster |
| fromiter | 3 elements | 353.0 | 152.2 | 2.32× faster |
| integer operator.add | 1,024 elements, int64 | 481.9 | 207.6 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 786.1 | 338.5 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.2 | 313.8 | 2.32× faster |
| integer floor divide | 1,024 elements, int64 | 1,604.6 | 690.3 | 2.32× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 370.1 | 159.2 | 2.32× faster |
| Output reuse: isinf | 512 × 3, float64 | 369.3 | 158.8 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.3 | 158.6 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,698.1 | 728.5 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 777.7 | 333.0 | 2.34× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 330.0 | 141.3 | 2.34× faster |
| in-place power | 3 elements | 292.0 | 125.0 | 2.34× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 367.1 | 157.0 | 2.34× faster |
| Column-major output: square | 16 × 8, float64, transposed | 335.1 | 143.3 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.9 | 312.8 | 2.34× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,555.8 | 4,934.5 | 2.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 326.5 | 139.4 | 2.34× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.9 | 189.5 | 2.34× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 367.5 | 156.8 | 2.34× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 367.3 | 156.7 | 2.34× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 368.0 | 156.9 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 539.1 | 229.8 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 595.7 | 253.9 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 445.1 | 189.7 | 2.35× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,589.1 | 4,934.8 | 2.35× faster |
| integer operator.less | 1,024 elements, int64 | 445.4 | 189.6 | 2.35× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,630.4 | 4,945.0 | 2.35× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,475.9 | 5,302.8 | 2.35× faster |
| copysign | 3 elements | 262.6 | 111.6 | 2.35× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,571.1 | 4,917.2 | 2.35× faster |
| fmin.different | 1,024 elements | 491.6 | 208.5 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.4 | 395.8 | 2.36× faster |
| operator.divmod | 1,024 elements | 2,240.8 | 950.1 | 2.36× faster |
| Column-major output: less | 16 × 8, float64, transposed | 369.0 | 156.4 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 613.8 | 260.1 | 2.36× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,649.3 | 4,936.2 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 704.8 | 298.5 | 2.36× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,595.3 | 4,910.3 | 2.36× faster |
| Array method: max | 1,024 elements | 467.7 | 198.0 | 2.36× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,589.5 | 4,905.3 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.6 | 260.1 | 2.36× faster |
| count nonzero | 16,384 values, packed bool | 754.2 | 318.8 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,250.0 | 2.37× faster |
| squared length | 16,384 values, packed bool | 755.4 | 319.2 | 2.37× faster |
| power | 3 elements | 269.8 | 114.0 | 2.37× faster |
| pow | 3 elements | 269.9 | 114.0 | 2.37× faster |
| integer operator.invert | 1,024 elements, int64 | 418.1 | 176.5 | 2.37× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 370.5 | 156.4 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.5 | 190.1 | 2.37× faster |
| Array method: min | 1,024 elements | 469.0 | 197.9 | 2.37× faster |
| reshape | 3 elements | 412.5 | 174.0 | 2.37× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,590.5 | 4,881.9 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 966.5 | 406.9 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 739.4 | 310.9 | 2.38× faster |
| array | 3 elements | 220.5 | 92.7 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 450.8 | 189.5 | 2.38× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 337.6 | 141.9 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 582.7 | 244.8 | 2.38× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,650.7 | 4,890.8 | 2.38× faster |
| Arguments: interp period | 512 elements | 9,402.1 | 3,945.8 | 2.38× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,661.3 | 4,893.5 | 2.38× faster |
| interp.periodic | 1,024 elements | 22,059.5 | 9,255.1 | 2.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 770.0 | 323.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.0 | 250.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 715.8 | 300.1 | 2.39× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 183.4 | 2.39× faster |
| integer floor divide | 3 elements, int64 | 252.9 | 106.0 | 2.39× faster |
| integer divmod | 1,024 elements, int64 | 2,225.6 | 932.4 | 2.39× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,679.7 | 4,892.7 | 2.39× faster |
| isnan | 3 elements | 237.9 | 99.6 | 2.39× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,647.1 | 4,875.6 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 630.5 | 263.7 | 2.39× faster |
| isfinite | 1,024 elements | 373.9 | 156.2 | 2.39× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 337.9 | 140.8 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 258.5 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.4 | 258.5 | 2.40× faster |
| Arguments: bincount weights | 8 elements | 338.2 | 140.6 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,020.5 | 3,750.0 | 2.41× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 335.5 | 139.4 | 2.41× faster |
| isinf | 3 elements | 238.5 | 99.0 | 2.41× faster |
| Arguments: fromiter count | 8 Python integers | 431.6 | 179.1 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.7 | 189.5 | 2.41× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,689.3 | 21,441.1 | 2.41× faster |
| signbit | 3 elements | 233.1 | 96.5 | 2.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 323.2 | 133.8 | 2.42× faster |
| signbit | 1,024 elements | 354.5 | 146.6 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,202.6 | 910.2 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 623.0 | 257.2 | 2.42× faster |
| isfinite | 3 elements | 238.5 | 98.4 | 2.42× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 402.0 | 165.7 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,708.0 | 2.43× faster |
| Arguments: tobytes order | 8 × 3, float64 | 243.7 | 100.4 | 2.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 478.6 | 197.1 | 2.43× faster |
| integer mod | 3 elements, int64 | 253.3 | 104.3 | 2.43× faster |
| integer remainder | 3 elements, int64 | 253.3 | 104.3 | 2.43× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,532.9 | 21,578.6 | 2.43× faster |
| normalize | 1,024 elements | 1,467.7 | 602.1 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 256.8 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 491.1 | 200.8 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,134.4 | 9,024.0 | 2.45× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 700.8 | 285.6 | 2.45× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,031.7 | 6,125.7 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 639.6 | 260.4 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 501.6 | 203.6 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,500.0 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,053.7 | 6,512.4 | 2.47× faster |
| degrees | 3 elements | 227.5 | 92.1 | 2.47× faster |
| rad2deg | 3 elements | 227.7 | 92.1 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 611.0 | 247.1 | 2.47× faster |
| transpose | 1 × 3 | 243.1 | 98.3 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 586.4 | 237.0 | 2.47× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,545.5 | 3,048.6 | 2.48× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,115.2 | 6,506.7 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 588.9 | 237.6 | 2.48× faster |
| transpose | 16 × 64 | 243.2 | 98.1 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 733.2 | 295.6 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 779.0 | 313.8 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 689.9 | 277.7 | 2.48× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 702.2 | 282.6 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.5 | 313.3 | 2.48× faster |
| empty like | 1,024 elements | 211.0 | 84.9 | 2.49× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,387.1 | 557.7 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 359.0 | 144.2 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 358.6 | 144.0 | 2.49× faster |
| radians | 3 elements | 228.4 | 91.7 | 2.49× faster |
| copysign | 1,024 elements | 707.5 | 284.0 | 2.49× faster |
| operator.divmod | 3 elements | 613.6 | 246.3 | 2.49× faster |
| deg2rad | 3 elements | 228.5 | 91.7 | 2.49× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.9 | 162.0 | 2.49× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 317.1 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.6 | 251.8 | 2.50× faster |
| square | 3 elements | 235.4 | 94.2 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 791.8 | 316.7 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,708.0 | 3,479.5 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 263.3 | 105.2 | 2.50× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,723.4 | 6,681.4 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 356.4 | 142.3 | 2.50× faster |
| where(condition): 1d | 512 elements | 1,095.8 | 437.5 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.9 | 251.8 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,003.1 | 798.2 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,377.5 | 6,120.6 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 696.1 | 277.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,957.9 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,468.7 | 583.3 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 739.9 | 293.8 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 685.2 | 272.0 | 2.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,029.1 | 408.3 | 2.52× faster |
| unravel index | 3 elements | 472.8 | 187.3 | 2.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 792.0 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 587.2 | 232.3 | 2.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 791.0 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 687.5 | 271.8 | 2.53× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,045.0 | 6,733.9 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 536.9 | 212.1 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 536.5 | 211.9 | 2.53× faster |
| column stack | 1,024 elements | 1,887.3 | 744.6 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,625.0 | 5,375.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 520.8 | 205.4 | 2.54× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,044.5 | 6,720.3 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 578.1 | 227.9 | 2.54× faster |
| bincount | 3 elements | 242.5 | 95.5 | 2.54× faster |
| Array protocol: pickle | 3 int64 elements | 2,848.4 | 1,121.1 | 2.54× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 397.0 | 156.2 | 2.54× faster |
| squared distance | 1,024 elements | 975.3 | 383.4 | 2.54× faster |
| integer divmod | 3 elements, int64 | 599.2 | 235.4 | 2.55× faster |
| hypot | 3 elements | 254.9 | 100.1 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 591.1 | 232.1 | 2.55× faster |
| around.decimals | 1,024 elements | 1,981.8 | 777.1 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,997.6 | 783.2 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 626.1 | 245.4 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,650.6 | 6,129.5 | 2.55× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 255.4 | 100.0 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 749.3 | 293.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,611.0 | 629.2 | 2.56× faster |
| logical and | 3 elements | 260.3 | 101.6 | 2.56× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,750.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 722.0 | 281.2 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 585.9 | 228.0 | 2.57× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,645.5 | 3,750.0 | 2.57× faster |
| count nonzero | 3 elements | 167.0 | 64.9 | 2.57× faster |
| round.decimals | 1,024 elements | 1,997.9 | 775.4 | 2.58× faster |
| squared length | 128 values, packed bool | 153.2 | 59.4 | 2.58× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 392,050.6 | 151,835.4 | 2.58× faster |
| maximum | 3 elements | 259.2 | 100.1 | 2.59× faster |
| integer negative | 3 elements, int64 | 228.2 | 88.1 | 2.59× faster |
| isscalar | 1,024 elements | 469.7 | 181.1 | 2.59× faster |
| integer abs | 3 elements, int64 | 227.8 | 87.7 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 696.6 | 268.1 | 2.60× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,979.0 | 3,833.5 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 728.7 | 279.8 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 594.9 | 228.4 | 2.60× faster |
| minimum | 3 elements | 259.7 | 99.7 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.6 | 257.3 | 2.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,425.0 | 5,916.7 | 2.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,393.7 | 5,897.9 | 2.61× faster |
| integer absolute | 3 elements, int64 | 228.7 | 87.6 | 2.61× faster |
| invert | 3 elements | 230.1 | 88.1 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,604.5 | 5,208.0 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.5 | 257.3 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 536.4 | 205.2 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 219.6 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 695.8 | 266.1 | 2.61× faster |
| isscalar | 3 elements | 469.9 | 179.6 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 699.7 | 267.4 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,459.0 | 4,375.0 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 577.5 | 220.4 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 706.7 | 269.7 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.1 | 221.7 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 706.4 | 269.5 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 679.4 | 259.1 | 2.62× faster |
| bitwise invert | 3 elements | 231.3 | 88.2 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 578.8 | 220.7 | 2.62× faster |
| sign | 1,024 elements | 977.4 | 372.6 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 679.8 | 259.1 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,479.0 | 4,375.0 | 2.62× faster |
| fabs | 3 elements | 235.1 | 89.6 | 2.62× faster |
| rint | 3 elements | 235.8 | 89.8 | 2.63× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,868.0 | 1,092.1 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 579.1 | 220.4 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.9 | 220.7 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.3 | 217.3 | 2.63× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 343.4 | 130.6 | 2.63× faster |
| bitwise not | 3 elements | 231.4 | 88.0 | 2.63× faster |
| sign | 3 elements | 234.1 | 89.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.5 | 792.0 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,677.1 | 5,958.4 | 2.63× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,838.6 | 2,979.2 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.7 | 215.2 | 2.63× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,273.0 | 483.4 | 2.63× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 917.0 | 2.64× faster |
| result type | 3 elements | 134.7 | 51.1 | 2.64× faster |
| result type | 1,024 elements | 134.7 | 51.1 | 2.64× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 799.8 | 303.2 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.5 | 216.1 | 2.64× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,230.5 | 1,979.2 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 619.5 | 234.4 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.7 | 217.4 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.6 | 219.4 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.4 | 215.8 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 534.6 | 201.9 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 742.2 | 280.3 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.6 | 215.8 | 2.65× faster |
| linalg.norm | 1,024 elements | 821.7 | 310.2 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.0 | 86.0 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 535.6 | 202.0 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 701.0 | 264.3 | 2.65× faster |
| unravel index | 1,024 elements | 1,881.8 | 709.5 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 743.0 | 279.6 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.4 | 213.5 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.5 | 217.4 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.1 | 217.6 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.6 | 218.1 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.4 | 217.9 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,209.0 | 4,958.5 | 2.66× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,956.1 | 733.9 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 700.2 | 262.7 | 2.67× faster |
| integer operator.power | 1,024 elements, int64 | 1,824.4 | 684.2 | 2.67× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,301.7 | 6,112.9 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 656.8 | 246.1 | 2.67× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 244.4 | 91.5 | 2.67× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,669.1 | 624.8 | 2.67× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 253.3 | 94.8 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.5 | 4,312.5 | 2.68× faster |
| searchsorted | 1,024 elements | 8,122.2 | 3,032.9 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 682.3 | 254.6 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 392.0 | 146.2 | 2.68× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 705.1 | 262.9 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 792.0 | 2.68× faster |
| atleast 2d | 3 elements | 322.6 | 120.2 | 2.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 588.4 | 219.2 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 4,375.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,375.0 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.5 | 250.7 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 721.8 | 268.6 | 2.69× faster |
| vstack | 1,024 elements | 1,490.7 | 554.7 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 590.5 | 219.7 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 582.8 | 216.8 | 2.69× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 387.5 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 583.1 | 216.9 | 2.69× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 812.8 | 302.3 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 681.5 | 253.3 | 2.69× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,576.7 | 7,273.0 | 2.69× faster |
| integer maximum | 3 elements, int64 | 256.8 | 95.4 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,135.7 | 793.3 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,562.5 | 4,291.5 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,562.5 | 3,917.0 | 2.70× faster |
| integer minimum | 3 elements, int64 | 258.5 | 95.8 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.5 | 259.4 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.1 | 251.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,335.3 | 864.3 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.1 | 219.1 | 2.70× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 255.3 | 94.4 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.4 | 218.9 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.9 | 214.2 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,652.8 | 610.4 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,917.0 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 596.0 | 219.7 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 733.4 | 270.3 | 2.71× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,067.0 | 1,130.1 | 2.71× faster |
| trunc | 3 elements | 244.3 | 90.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,520.5 | 3,875.0 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.3 | 233.7 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,957.8 | 720.1 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 230.3 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.1 | 230.8 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.0 | 3,750.0 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 601.9 | 220.9 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.6 | 230.8 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,832.5 | 671.6 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 749.7 | 274.7 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,832.4 | 670.9 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 722.2 | 264.0 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 633.1 | 231.4 | 2.74× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 603.8 | 220.5 | 2.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.6 | 209.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,167.0 | 3,708.0 | 2.74× faster |
| diag | 32 elements | 903.1 | 329.3 | 2.74× faster |
| diagonal | 32 × 32 | 401.5 | 146.4 | 2.74× faster |
| Output reuse: mean | 512 × 3, float64 | 5,231.5 | 1,906.6 | 2.74× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 12,169.8 | 4,429.3 | 2.75× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 552.9 | 201.0 | 2.75× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 12,193.5 | 4,430.3 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.0 | 226.2 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.7 | 230.8 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.9 | 141.9 | 2.75× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,880.3 | 3,223.6 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,291.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,833.0 | 4,291.0 | 2.76× faster |
| fmax | 3 elements | 271.2 | 98.3 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 585.6 | 212.2 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.0 | 206.4 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 679.3 | 245.8 | 2.76× faster |
| operator.floordiv | 3 elements | 265.8 | 96.1 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,666.5 | 4,937.5 | 2.77× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 594.3 | 214.5 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.2 | 227.7 | 2.78× faster |
| diagonal | 1 × 3 | 405.1 | 145.9 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.4 | 228.4 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,979.5 | 3,229.5 | 2.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,541.7 | 554.2 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,844.0 | 662.0 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,017.4 | 724.1 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.1 | 227.9 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.5 | 226.9 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,394.9 | 1,217.8 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,966.8 | 705.2 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.0 | 3,250.0 | 2.79× faster |
| sqrt | 3 elements | 226.7 | 81.1 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 885.4 | 316.7 | 2.80× faster |
| fmin | 3 elements | 270.6 | 96.7 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,048.2 | 730.8 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 595.5 | 212.4 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,812.5 | 646.3 | 2.80× faster |
| Array method: astype | 1,024 elements | 650.1 | 231.6 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 572.4 | 203.9 | 2.81× faster |
| nonzero | 3 elements | 339.4 | 120.9 | 2.81× faster |
| absolute | 3 elements | 235.0 | 83.7 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,291.5 | 4,729.5 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 741.2 | 263.7 | 2.81× faster |
| abs | 3 elements | 235.4 | 83.7 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 581.2 | 206.4 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.5 | 885.7 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,498.4 | 886.1 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.9 | 884.9 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.9 | 250.2 | 2.82× faster |
| flip | 3 elements | 273.5 | 96.9 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.6 | 884.8 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,498.0 | 884.8 | 2.82× faster |
| flip | 1,024 elements | 274.4 | 97.1 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 234.9 | 83.1 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 235.7 | 83.3 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,405.1 | 1,203.3 | 2.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 250.0 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 750.5 | 264.6 | 2.84× faster |
| 3D vector component-wise division | pre-existing rows | 265.4 | 93.5 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,811.9 | 638.3 | 2.84× faster |
| atleast 2d | 1,024 elements | 343.3 | 120.8 | 2.84× faster |
| Arguments: astype dtype | 8 × 3, float64 | 238.8 | 84.0 | 2.84× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,645.5 | 3,041.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.0 | 2.84× faster |
| column stack | 3 elements | 1,105.1 | 388.0 | 2.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 533.6 | 187.2 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 264.0 | 92.6 | 2.85× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,029.0 | 3,517.6 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 713.1 | 250.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 739.6 | 259.1 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 714.7 | 250.3 | 2.86× faster |
| logical not | 3 elements | 232.0 | 81.2 | 2.86× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,040.3 | 3,510.1 | 2.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,159.3 | 405.1 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 3,042.0 | 2.86× faster |
| arange | 3 elements | 258.6 | 90.3 | 2.86× faster |
| ix  | 1,024 elements | 1,317.0 | 459.8 | 2.86× faster |
| squeeze | 1 × 3 | 198.9 | 69.4 | 2.87× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 594.4 | 207.3 | 2.87× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,762.4 | 3,752.8 | 2.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,383.0 | 1,179.4 | 2.87× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 667.0 | 232.4 | 2.87× faster |
| Output reuse: right shift | 512 × 3, int64 | 593.4 | 206.7 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,731.3 | 950.8 | 2.87× faster |
| negative | 3 elements | 234.3 | 81.1 | 2.89× faster |
| integer positive | 3 elements, int64 | 231.7 | 80.2 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 429.0 | 148.1 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 734.7 | 253.3 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 233.4 | 2.90× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 589.3 | 202.9 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,282.9 | 785.6 | 2.91× faster |
| positive | 3 elements | 233.3 | 80.1 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 718.4 | 246.6 | 2.91× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,030.6 | 1,040.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,667.0 | 4,687.5 | 2.92× faster |
| Array method: sum | 1,024 elements | 574.4 | 196.9 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,794.1 | 957.4 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 695.6 | 238.3 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 695.3 | 238.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,209.0 | 4,521.0 | 2.92× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 863.3 | 295.3 | 2.92× faster |
| ix  | 3 elements | 1,297.0 | 443.5 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,440.4 | 1,176.0 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.0 | 232.6 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 758.6 | 259.1 | 2.93× faster |
| Output reuse: left shift | 512 × 3, int64 | 598.5 | 204.4 | 2.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 531.2 | 181.4 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 692.1 | 236.3 | 2.93× faster |
| bool | scalar 3 | 166.4 | 56.7 | 2.93× faster |
| bool | scalar 1,024 | 166.4 | 56.7 | 2.93× faster |
| logical xor | 3 elements | 258.0 | 87.8 | 2.94× faster |
| around.decimals | 3 elements | 1,453.0 | 494.2 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 730.5 | 248.4 | 2.94× faster |
| round.decimals | 3 elements | 1,456.9 | 495.4 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 4,500.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 722.5 | 245.1 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.7 | 881.8 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,602.7 | 882.2 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.4 | 880.9 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.2 | 881.2 | 2.95× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 721.2 | 244.1 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.3 | 880.9 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,170.8 | 732.9 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,017.7 | 681.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,333.0 | 4,500.0 | 2.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 707.0 | 238.6 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 241.7 | 81.5 | 2.97× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,048.0 | 2,713.3 | 2.97× faster |
| floor | 3 elements | 231.2 | 77.9 | 2.97× faster |
| fliplr | 3 elements | 236.7 | 79.7 | 2.97× faster |
| random.uniform | 1,024 elements | 5,110.7 | 1,720.7 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 707.8 | 238.3 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.4 | 227.7 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 689.6 | 231.8 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.5 | 229.3 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,292.2 | 768.9 | 2.98× faster |
| Arguments: searchsorted right | 512 elements | 658.3 | 220.8 | 2.98× faster |
| true divide | 3 elements | 248.5 | 83.3 | 2.98× faster |
| add | 3 elements | 256.6 | 86.0 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 613.1 | 205.4 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 686.7 | 229.8 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,844.1 | 951.2 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 696.3 | 232.6 | 2.99× faster |
| fliplr | 1,024 elements | 237.4 | 79.3 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 226.1 | 3.00× faster |
| Output reuse: maximum | 512 × 3, float64 | 919.5 | 306.7 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 243.9 | 81.3 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,938.0 | 4,312.5 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,333.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 791.0 | 3.00× faster |
| dot | 1,024 elements | 506.7 | 168.6 | 3.01× faster |
| Output reuse: minimum | 512 × 3, float64 | 922.6 | 306.9 | 3.01× faster |
| subtract | 3 elements | 254.2 | 84.5 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,433.6 | 1,141.0 | 3.01× faster |
| matmul | 1,024 elements | 664.0 | 220.5 | 3.01× faster |
| Output reuse: floor | 8 × 3, float64 | 208.7 | 69.3 | 3.01× faster |
| logical or | 3 elements | 259.6 | 86.2 | 3.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,583.3 | 856.3 | 3.02× faster |
| broadcast arrays | 1,024 elements | 755.5 | 250.3 | 3.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.4 | 858.7 | 3.02× faster |
| divide | 3 elements | 250.7 | 83.0 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,585.6 | 855.8 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.2 | 225.3 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,208.0 | 730.0 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 692.7 | 229.0 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.1 | 82.3 | 3.03× faster |
| multiply | 3 elements | 257.0 | 84.9 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 242.7 | 80.1 | 3.03× faster |
| ceil | 3 elements | 231.0 | 76.1 | 3.04× faster |
| Output reuse: abs | 8 × 3, float64 | 207.0 | 68.1 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,808.6 | 922.9 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,809.4 | 922.9 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,590.7 | 850.9 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 736.8 | 241.9 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 792.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| linalg.det | 32 × 32 | 4,833.3 | 1,583.4 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.8 | 595.8 | 3.05× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,770.7 | 4,836.7 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.0 | 850.3 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 698.1 | 228.5 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 459.6 | 150.4 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 750.0 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 459.3 | 150.1 | 3.06× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 617.2 | 201.5 | 3.06× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,348.6 | 1,417.7 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| integer power | 3 elements, int64 | 253.0 | 82.2 | 3.08× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 619.9 | 201.4 | 3.08× faster |
| integer pow | 3 elements, int64 | 253.4 | 82.2 | 3.08× faster |
| Output reuse: logical not | 8 × 3, float64 | 216.1 | 70.1 | 3.08× faster |
| determinant | 32 × 32 | 4,827.1 | 1,563.9 | 3.09× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,884.0 | 3,195.3 | 3.09× faster |
| broadcast arrays | 3 elements | 774.6 | 250.2 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,206.7 | 712.7 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.6 | 712.9 | 3.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,530.1 | 816.1 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,782.0 | 5,403.4 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,534.3 | 815.9 | 3.11× faster |
| diag | 3 elements | 655.9 | 211.1 | 3.11× faster |
| Output reuse: sign | 8 × 3, float64 | 217.4 | 69.9 | 3.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,800.4 | 5,392.7 | 3.12× faster |
| floor divide | 3 elements | 266.3 | 85.4 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 726.6 | 232.7 | 3.12× faster |
| diff | 1,024 elements | 1,372.4 | 439.3 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,394.7 | 445.7 | 3.13× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,186.2 | 7,089.7 | 3.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.6 | 231.8 | 3.13× faster |
| integer add | 3 elements, int64 | 254.0 | 81.0 | 3.14× faster |
| Output reuse: invert | 8 × 3, int64 | 204.4 | 65.1 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 729.5 | 3.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,750.0 | 3.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,093.4 | 2,248.9 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 737.0 | 233.6 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 791.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 791.0 | 3.16× faster |
| Output reuse: amax | 512 × 3, float64 | 6,585.1 | 2,081.8 | 3.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 304.1 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 329.4 | 103.9 | 3.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 991.7 | 312.5 | 3.17× faster |
| bitwise and | 3 elements | 252.8 | 79.6 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,293.1 | 1,351.7 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,491.9 | 784.5 | 3.18× faster |
| distance | 1,024 elements | 1,301.5 | 409.6 | 3.18× faster |
| hypot | 1,024 elements | 2,271.5 | 714.4 | 3.18× faster |
| frombuffer.offset | 3 elements | 332.1 | 104.4 | 3.18× faster |
| bitwise xor | 3 elements | 252.3 | 79.3 | 3.18× faster |
| integer greater | 3 elements, int64 | 255.2 | 80.2 | 3.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.6 | 295.9 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 916.0 | 3.18× faster |
| integer less equal | 3 elements, int64 | 253.7 | 79.6 | 3.19× faster |
| integer less | 3 elements, int64 | 255.0 | 80.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 1,437.5 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,312.8 | 724.9 | 3.19× faster |
| 2D vector unary plus | pre-existing rows | 243.5 | 76.3 | 3.19× faster |
| integer equal | 3 elements, int64 | 252.8 | 79.2 | 3.19× faster |
| inner | 1,024 elements | 613.5 | 192.1 | 3.19× faster |
| integer operator.positive | 3 elements, int64 | 244.0 | 76.4 | 3.19× faster |
| sort | 3 elements, non-monotonic | 533.5 | 166.9 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,862.4 | 3,390.5 | 3.20× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| integer not equal | 3 elements, int64 | 255.0 | 79.5 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,400.8 | 436.6 | 3.21× faster |
| 3D vector unary plus | pre-existing rows | 244.3 | 76.1 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 735.8 | 229.2 | 3.21× faster |
| copy | 3 elements | 281.9 | 87.8 | 3.21× faster |
| bitwise or | 3 elements | 254.7 | 79.3 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,012.0 | 2,805.7 | 3.21× faster |
| integer greater equal | 3 elements, int64 | 254.9 | 79.2 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,052.9 | 2,806.6 | 3.23× faster |
| Arguments: unique equal nan | 512 elements | 7,500.0 | 2,325.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 917.0 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,931.1 | 3,384.8 | 3.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 1,070.8 | 3.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,221.4 | 1,923.2 | 3.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 300.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,562.5 | 791.5 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.7 | 828.9 | 3.24× faster |
| less equal | 3 elements | 260.0 | 80.2 | 3.24× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.8 | 62.5 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.8 | 826.2 | 3.25× faster |
| eye | 32 × 32 | 996.1 | 306.6 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.2 | 826.5 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,645.5 | 3,584.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.2 | 826.2 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.4 | 825.8 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,331.4 | 6,556.9 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.5 | 3,521.0 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 357.4 | 109.8 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 694.7 | 213.4 | 3.26× faster |
| array | 1,024 elements | 20,045.8 | 6,156.7 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,479.5 | 3,520.5 | 3.26× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,997.5 | 919.1 | 3.26× faster |
| positive | 1,024 elements | 631.3 | 193.5 | 3.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,625.0 | 1,417.0 | 3.26× faster |
| integer multiply | 3 elements, int64 | 255.7 | 78.3 | 3.27× faster |
| fmin.different | 3 elements | 251.8 | 77.1 | 3.27× faster |
| integer subtract | 3 elements, int64 | 252.0 | 77.1 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,354.0 | 4,083.0 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.3 | 821.6 | 3.27× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,391.6 | 6,538.8 | 3.27× faster |
| right shift | 3 elements | 253.2 | 77.3 | 3.28× faster |
| greater | 3 elements | 261.4 | 79.8 | 3.28× faster |
| equal | 3 elements | 259.8 | 79.3 | 3.28× faster |
| less | 3 elements | 262.5 | 80.1 | 3.28× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 630.7 | 192.4 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,542.0 | 3,520.5 | 3.28× faster |
| not equal | 3 elements | 261.1 | 79.6 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,354.5 | 4,062.5 | 3.29× faster |
| cumprod | 1,024 elements | 4,409.2 | 1,341.2 | 3.29× faster |
| greater equal | 3 elements | 260.7 | 79.3 | 3.29× faster |
| squared length | 1,024 elements | 523.3 | 159.1 | 3.29× faster |
| 2D vector negation | pre-existing rows | 245.4 | 74.6 | 3.29× faster |
| hstack | 1,024 elements | 1,148.6 | 349.1 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.5 | 825.4 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,722.2 | 827.1 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,718.6 | 825.8 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.8 | 827.0 | 3.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 387.0 | 117.5 | 3.29× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 619.2 | 188.0 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,726.6 | 827.3 | 3.30× faster |
| logical and | 1,024 elements | 1,059.0 | 321.3 | 3.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 388.0 | 117.7 | 3.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,812.5 | 3,583.0 | 3.30× faster |
| 3D vector negation | pre-existing rows | 245.1 | 74.3 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.6 | 825.2 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,727.9 | 826.2 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.9 | 824.5 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,071.7 | 4,250.2 | 3.31× faster |
| remainder | 3 elements | 266.2 | 80.3 | 3.32× faster |
| left shift | 3 elements | 252.1 | 76.0 | 3.32× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.6 | 174.1 | 3.32× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 610.6 | 183.9 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,831.4 | 2,657.5 | 3.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 357.3 | 107.4 | 3.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,859.1 | 2,660.8 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 385.9 | 115.9 | 3.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,861.7 | 2,661.1 | 3.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 954.9 | 286.6 | 3.33× faster |
| mod | 3 elements | 267.6 | 80.3 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 3,562.5 | 3.33× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,230.1 | 968.5 | 3.34× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,291.5 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,916.5 | 3,562.5 | 3.34× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,106.7 | 10,191.9 | 3.35× faster |
| Output reuse: square | 8 × 3, float64 | 208.2 | 62.2 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,893.4 | 2,656.9 | 3.35× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,008.4 | 300.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 916.5 | 3.36× faster |
| stack | 1,024 elements | 1,579.6 | 469.5 | 3.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 227.1 | 67.5 | 3.36× faster |
| 3D vector subtraction | pre-existing rows | 269.8 | 80.1 | 3.37× faster |
| full | 1,024 elements | 659.0 | 195.6 | 3.37× faster |
| count nonzero | 1,024 elements | 511.4 | 151.6 | 3.37× faster |
| random.rand | 3 elements | 376.5 | 111.6 | 3.37× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 589.5 | 174.5 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 875.0 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,950.2 | 575.7 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 3,834.0 | 3.39× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 209.0 | 3.39× faster |
| Output reuse: negative | 8 × 3, float64 | 206.6 | 60.9 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,124.4 | 331.3 | 3.39× faster |
| vecdot | 1,024 elements | 627.6 | 184.8 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,958.0 | 3,520.5 | 3.40× faster |
| 2D vector subtraction | pre-existing rows | 269.1 | 79.2 | 3.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,062.5 | 312.5 | 3.40× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,098.1 | 2,085.9 | 3.40× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.7 | 80.3 | 3.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.6 | 61.7 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,270.5 | 958.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,702.1 | 497.9 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 748.2 | 218.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.7 | 61.5 | 3.43× faster |
| 3D vector addition | pre-existing rows | 273.9 | 79.9 | 3.43× faster |
| Output reuse: add | 8 × 3, float64 | 354.1 | 103.1 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,291.5 | 958.0 | 3.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 502.0 | 3.44× faster |
| Array method: prod | 3 elements | 437.1 | 127.1 | 3.44× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.8 | 79.0 | 3.44× faster |
| rollaxis | 16 × 64 | 395.6 | 114.9 | 3.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,083.5 | 3,792.0 | 3.45× faster |
| rollaxis | 1 × 3 | 395.9 | 114.7 | 3.45× faster |
| Array method: max | 3 elements | 375.3 | 108.6 | 3.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,126.1 | 1,482.7 | 3.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,179.4 | 629.2 | 3.46× faster |
| flatnonzero | 3 elements | 595.6 | 171.8 | 3.47× faster |
| Array method: min | 3 elements | 376.5 | 108.6 | 3.47× faster |
| integer operator.less | 3 elements, int64 | 271.2 | 78.2 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,772.5 | 2,815.1 | 3.47× faster |
| greater | 1,024 elements | 667.8 | 192.3 | 3.47× faster |
| 2D vector addition | pre-existing rows | 273.4 | 78.6 | 3.48× faster |
| greater equal | 1,024 elements | 668.0 | 191.9 | 3.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,969.6 | 565.4 | 3.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.5 | 60.7 | 3.48× faster |
| not equal | 1,024 elements | 668.4 | 191.7 | 3.49× faster |
| less equal | 1,024 elements | 667.7 | 191.4 | 3.49× faster |
| integer operator.equal | 3 elements, int64 | 271.1 | 77.7 | 3.49× faster |
| logical not | 1,024 elements | 637.9 | 182.5 | 3.50× faster |
| integer operator.less equal | 3 elements, int64 | 272.3 | 77.9 | 3.50× faster |
| equal | 1,024 elements | 668.7 | 191.2 | 3.50× faster |
| eye | 2 × 2 | 685.9 | 196.0 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 250.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| integer operator.not equal | 3 elements, int64 | 271.6 | 77.6 | 3.50× faster |
| integer operator.greater equal | 3 elements, int64 | 271.6 | 77.6 | 3.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,709.0 | 2,488.1 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,960.0 | 559.9 | 3.50× faster |
| integer operator.greater | 3 elements, int64 | 271.7 | 77.6 | 3.50× faster |
| operator.matmul | 1,024 elements | 672.7 | 191.8 | 3.51× faster |
| intp | scalar 3 | 194.4 | 55.4 | 3.51× faster |
| int64 | scalar 1,024 | 194.5 | 55.4 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,577.8 | 1,017.5 | 3.52× faster |
| less | 1,024 elements | 673.1 | 191.2 | 3.52× faster |
| int64 | scalar 3 | 195.1 | 55.4 | 3.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,196.9 | 907.1 | 3.52× faster |
| Array method: prod | 1,024 elements | 1,746.7 | 494.9 | 3.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,204.3 | 906.9 | 3.53× faster |
| vstack | 3 elements | 1,188.4 | 336.1 | 3.54× faster |
| intp | scalar 1,024 | 195.6 | 55.2 | 3.54× faster |
| full like | 1,024 elements | 761.0 | 214.7 | 3.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.7 | 57.7 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 424.7 | 119.5 | 3.55× faster |
| operator.right shift | 3 elements | 268.4 | 75.5 | 3.55× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.7 | 162.1 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.6 | 250.0 | 3.56× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 584.3 | 164.2 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,375.0 | 1,791.5 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.2 | 161.6 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.0 | 583.0 | 3.57× faster |
| diff | 3 elements | 1,160.3 | 324.7 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,812.5 | 1,625.0 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,422.2 | 956.7 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,423.3 | 956.7 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.4 | 697.6 | 3.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 588.1 | 164.1 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 917.0 | 3.59× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,049.8 | 1,128.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,291.0 | 916.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,292.0 | 1,750.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 590.2 | 164.1 | 3.60× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.6 | 75.2 | 3.60× faster |
| Output reuse: rint | 8 × 3, float64 | 201.9 | 56.1 | 3.60× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,847.2 | 3,569.4 | 3.60× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,824.1 | 1,339.8 | 3.60× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.4 | 75.3 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,546.7 | 706.5 | 3.60× faster |
| Output reuse: positive | 8 × 3, float64 | 210.2 | 58.3 | 3.61× faster |
| operator.left shift | 3 elements | 270.6 | 75.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,978.7 | 547.9 | 3.61× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.5 | 599.9 | 3.61× faster |
| integer operator.subtract | 3 elements, int64 | 266.9 | 73.9 | 3.61× faster |
| Output reuse: round | 512 × 3, float64 | 751.6 | 208.1 | 3.61× faster |
| integer operator.add | 3 elements, int64 | 272.3 | 75.3 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,823.2 | 503.6 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,179.9 | 602.1 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,812.5 | 1,604.5 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,895.5 | 1,625.0 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,566.7 | 706.9 | 3.63× faster |
| integer operator.multiply | 3 elements, int64 | 272.1 | 74.9 | 3.63× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 221,925.2 | 60,959.0 | 3.64× faster |
| operator.xor | 3 elements | 274.1 | 75.2 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,229.5 | 1,708.5 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,575.8 | 979.5 | 3.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.4 | 591.7 | 3.65× faster |
| Arguments: index tuple | 8 × 3, float64 | 933.6 | 255.6 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,708.5 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,791.0 | 1,583.0 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,270.5 | 1,708.0 | 3.67× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.7 | 57.1 | 3.67× faster |
| where | 1,024 elements | 1,043.3 | 284.0 | 3.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.5 | 587.5 | 3.68× faster |
| logical xor | 1,024 elements | 976.1 | 264.5 | 3.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.3 | 586.6 | 3.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,593.1 | 2,325.5 | 3.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,168.0 | 586.6 | 3.70× faster |
| count nonzero | 128 values, packed bool | 153.5 | 41.5 | 3.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 833.5 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,375.2 | 1,181.6 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,627.0 | 2,324.5 | 3.71× faster |
| Output reuse: divide | 8 × 3, float64 | 347.1 | 93.5 | 3.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,289.6 | 6,539.6 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 583.0 | 3.72× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,475.4 | 396.9 | 3.72× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,302.1 | 6,537.5 | 3.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,783.3 | 479.2 | 3.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,208.5 | 3.72× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,133.3 | 304.2 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 733.2 | 196.7 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 792.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,542.0 | 1,750.0 | 3.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,277.1 | 341.6 | 3.74× faster |
| trace | 32 × 32 | 707.7 | 189.2 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 216.7 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,937.5 | 1,583.0 | 3.75× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 557,227.9 | 148,349.8 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,565.4 | 949.2 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,602.7 | 692.4 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,875.0 | 1,562.5 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,584.0 | 1,750.0 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 678.1 | 180.0 | 3.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 579.2 | 3.78× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,468.8 | 1,445.8 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 209.0 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,987.2 | 3,959.1 | 3.79× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.5 | 209.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 792.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 209.0 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,464.5 | 1,441.7 | 3.79× faster |
| Arguments: take clip | 8 × 3, float64 | 709.5 | 187.1 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.5 | 883.1 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,795.8 | 6,529.2 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,541.0 | 1,458.0 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,140.8 | 825.8 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.5 | 881.3 | 3.80× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,976.9 | 7,352.5 | 3.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,839.6 | 6,527.1 | 3.81× faster |
| identity | 32 × 32 | 1,243.1 | 326.4 | 3.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.5 | 55.0 | 3.81× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 640.0 | 168.0 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,356.0 | 880.9 | 3.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,363.8 | 882.5 | 3.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 790.5 | 207.3 | 3.81× faster |
| array equiv | 3 elements | 929.0 | 243.5 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,763.0 | 724.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,812.5 | 1,520.5 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,365.9 | 880.2 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,917.0 | 1,542.0 | 3.84× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 445.9 | 116.2 | 3.84× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 646.3 | 168.0 | 3.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.0 | 1,227.1 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,583.0 | 1,708.5 | 3.85× faster |
| Array method: any | 3 elements | 734.9 | 190.6 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,662.1 | 949.5 | 3.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,604.5 | 1,709.0 | 3.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.0 | 792.0 | 3.87× faster |
| Output reuse: subtract | 8 × 3, float64 | 351.6 | 90.9 | 3.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,441.6 | 6,568.8 | 3.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 352.2 | 90.9 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,812.5 | 1,500.0 | 3.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,824.1 | 728.8 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,417.0 | 3.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,687.5 | 691.6 | 3.89× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,815.2 | 3,553.6 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,084.0 | 792.0 | 3.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.8 | 859.1 | 3.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 791.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,521.0 | 1,416.0 | 3.90× faster |
| logical or | 1,024 elements | 1,063.1 | 272.6 | 3.90× faster |
| array equal | 3 elements | 788.2 | 202.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,032.4 | 2,825.0 | 3.91× faster |
| array equiv | 1,024 elements | 1,385.4 | 354.7 | 3.91× faster |
| interp.unordered | 3 elements | 520.9 | 133.3 | 3.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 351.0 | 89.8 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,644.4 | 2,466.5 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,643.4 | 2,465.8 | 3.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.5 | 855.6 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,654.2 | 6,545.9 | 3.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.2 | 855.5 | 3.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,631.3 | 6,533.4 | 3.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 562.5 | 3.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,291.5 | 583.0 | 3.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.6 | 850.3 | 3.93× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,942.8 | 3,030.5 | 3.94× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.1 | 144.9 | 3.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,884.8 | 730.5 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,358.6 | 850.3 | 3.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 791.0 | 3.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,845.8 | 6,541.6 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.0 | 959.0 | 3.95× faster |
| Array method: all | 1,024 elements | 1,069.0 | 270.4 | 3.95× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,080.3 | 13,677.1 | 3.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 959.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,437.5 | 1,375.0 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,770.5 | 1,459.0 | 3.96× faster |
| round | 1,024 elements | 761.3 | 192.4 | 3.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 651.7 | 164.7 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 656.9 | 166.0 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.7 | 166.0 | 3.96× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,410.7 | 355.8 | 3.96× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.7 | 144.2 | 3.97× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,662.6 | 1,173.9 | 3.97× faster |
| ones | 1,024 elements | 707.4 | 178.0 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.1 | 144.2 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,292.0 | 1,583.0 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 579.8 | 145.8 | 3.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.8 | 114.2 | 3.98× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,202.6 | 1,555.1 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 578.6 | 144.9 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 459.0 | 3.99× faster |
| repeat | 1,024 elements | 1,261.2 | 315.6 | 4.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,653.5 | 1,164.4 | 4.00× faster |
| ravel multi index | 3 elements | 608.6 | 152.2 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 580.9 | 145.2 | 4.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 360.5 | 90.1 | 4.00× faster |
| integer true divide | 3 elements, int64 | 529.4 | 132.3 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 458.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,091.8 | 1,021.5 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,092.4 | 1,021.0 | 4.01× faster |
| Output reuse: prod | 512 × 3, float64 | 3,777.0 | 942.3 | 4.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 360.6 | 89.9 | 4.01× faster |
| around | 1,024 elements | 799.9 | 199.3 | 4.01× faster |
| array equal | 1,024 elements | 1,251.6 | 311.8 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,103.8 | 1,021.6 | 4.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,311.0 | 823.1 | 4.02× faster |
| integer divide | 3 elements, int64 | 533.2 | 132.4 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 702.5 | 174.1 | 4.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.9 | 129.8 | 4.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.8 | 550.0 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.7 | 128.4 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,229.5 | 1,542.0 | 4.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,689.0 | 665.4 | 4.04× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.2 | 458.4 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.5 | 875.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,542.0 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.1 | 383.4 | 4.05× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 619.1 | 152.7 | 4.05× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 4,229.2 | 4.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 770.5 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 708.0 | 174.5 | 4.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,292.2 | 809.2 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,270.5 | 1,541.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,395.5 | 834.0 | 4.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,296.4 | 808.6 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,362.4 | 15,519.2 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 459.0 | 4.08× faster |
| trace | 1 × 3 | 697.9 | 170.7 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.0 | 162.8 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,862.1 | 699.2 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 458.0 | 4.09× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,120.4 | 2,469.5 | 4.10× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 443.1 | 108.1 | 4.10× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 445.2 | 108.6 | 4.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.6 | 162.8 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.3 | 129.2 | 4.11× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,603.9 | 389.7 | 4.12× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,816.7 | 1,412.7 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.7 | 130.5 | 4.12× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,180.5 | 10,942.3 | 4.13× faster |
| Arguments: take wrap | 8 × 3, float64 | 728.6 | 176.0 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 681.3 | 164.4 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 673.5 | 162.4 | 4.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,667.0 | 1,125.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 543.8 | 130.9 | 4.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| meshgrid | two 32-element vectors | 6,354.3 | 1,523.9 | 4.17× faster |
| Output reuse: copysign | 512 × 3, float64 | 942.8 | 225.9 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,395.5 | 1,292.0 | 4.18× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.2 | 44.3 | 4.18× faster |
| cumsum | 1,024 elements | 4,467.3 | 1,064.9 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 555.3 | 132.3 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 668.9 | 159.2 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 560.6 | 133.1 | 4.21× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 792.8 | 188.2 | 4.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 1,125.0 | 4.22× faster |
| squared length | 128 values, stepped bool | 203.9 | 48.2 | 4.23× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 532.4 | 125.8 | 4.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,425.3 | 809.1 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,853.3 | 4,689.0 | 4.23× faster |
| 3D vector addition | indexed row, tuple as left operand | 562.1 | 132.5 | 4.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 179.7 | 42.3 | 4.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,525.4 | 829.1 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 526.7 | 123.8 | 4.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,947.3 | 2,807.6 | 4.26× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,188.9 | 11,785.0 | 4.26× faster |
| interp | 3 elements | 517.3 | 121.3 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.5 | 161.1 | 4.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,128.1 | 264.2 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 688.2 | 160.8 | 4.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 537.2 | 125.3 | 4.29× faster |
| argmax | 1,024 elements | 1,287.1 | 299.7 | 4.29× faster |
| 2D vector addition | indexed row, tuple as right operand | 538.2 | 125.3 | 4.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,270.5 | 1,458.0 | 4.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.8 | 817.9 | 4.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,666.0 | 1,083.5 | 4.31× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.8 | 325.0 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 204.8 | 47.5 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 208.0 | 48.2 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 208.3 | 48.2 | 4.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,085.4 | 713.9 | 4.32× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 190,476.1 | 44,052.1 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 202.8 | 46.9 | 4.32× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,608.8 | 372.0 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 671.4 | 155.0 | 4.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,708.3 | 2,470.9 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 500.0 | 4.33× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 450.8 | 103.9 | 4.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,577.8 | 824.5 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,107.9 | 4,626.1 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 673.5 | 154.9 | 4.35× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 638.4 | 146.4 | 4.36× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,908.5 | 1,583.6 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 617.8 | 141.6 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 622.2 | 142.6 | 4.36× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 772.2 | 176.9 | 4.37× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 320.9 | 73.4 | 4.37× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.7 | 127.3 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 1,084.0 | 4.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,354.0 | 765.3 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 551.0 | 125.7 | 4.38× faster |
| indices | 32 × 32 | 2,074.7 | 472.9 | 4.39× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 104.5 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,381.5 | 2,133.8 | 4.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,867.8 | 2,470.4 | 4.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.9 | 362.5 | 4.40× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,390.9 | 768.8 | 4.41× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,640.5 | 824.5 | 4.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,640.8 | 824.2 | 4.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,644.0 | 823.9 | 4.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 561.8 | 127.0 | 4.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 561.9 | 126.9 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,541.5 | 1,250.0 | 4.43× faster |
| identity | 2 × 2 | 932.3 | 210.0 | 4.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 574.1 | 129.2 | 4.44× faster |
| floor divide | 1,024 elements | 5,157.8 | 1,159.5 | 4.45× faster |
| Arguments: index range | 8 × 3, float64 | 1,244.8 | 279.8 | 4.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,933.1 | 883.5 | 4.45× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,308.5 | 1,640.1 | 4.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,325.9 | 746.2 | 4.46× faster |
| integer operator.true divide | 3 elements, int64 | 551.0 | 123.6 | 4.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 575.4 | 128.9 | 4.46× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,391.2 | 311.0 | 4.47× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,759.0 | 839.1 | 4.48× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,689.6 | 377.1 | 4.48× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,523.3 | 8,816.5 | 4.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,361.7 | 749.7 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 632.2 | 140.9 | 4.49× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,620.1 | 806.6 | 4.49× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 632.8 | 140.9 | 4.49× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,667.4 | 593.1 | 4.50× faster |
| Output reuse: var | 512 × 3, float64 | 12,992.4 | 2,888.4 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 618.3 | 137.4 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 627.9 | 139.3 | 4.51× faster |
| Array method: mean | 1,024 elements | 1,395.9 | 309.5 | 4.51× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,642.7 | 364.0 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 627.4 | 139.0 | 4.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,616.1 | 578.8 | 4.52× faster |
| Arguments: ones like shape | 8 × 3, float64 | 797.1 | 175.9 | 4.53× faster |
| Arguments: searchsorted right | 8 elements | 629.5 | 138.9 | 4.53× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,938.4 | 5,501.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| Output reuse: not equal | 512 × 3, float64 | 919.3 | 202.2 | 4.55× faster |
| divmod | 3 elements | 609.4 | 134.0 | 4.55× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 819.6 | 180.2 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,641.4 | 580.1 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,641.9 | 580.1 | 4.55× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,700.1 | 811.3 | 4.56× faster |
| Output reuse: std | 512 × 3, float64 | 13,479.8 | 2,950.2 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 621.4 | 135.7 | 4.58× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,461.4 | 1,847.7 | 4.58× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 4,633.8 | 1,011.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 621.8 | 135.7 | 4.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,015.8 | 875.2 | 4.59× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,790.0 | 823.9 | 4.60× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,328.3 | 1,156.7 | 4.61× faster |
| Output reuse: amin | 512 × 3, float64 | 6,593.1 | 1,429.5 | 4.61× faster |
| vecdot | 3 elements | 475.9 | 102.9 | 4.62× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,133.2 | 893.5 | 4.63× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,997.9 | 1,079.1 | 4.63× faster |
| Arguments: full like shape | 8 × 3, float64 | 802.8 | 173.3 | 4.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,360.4 | 724.4 | 4.64× faster |
| ones like | 1,024 elements | 885.3 | 190.7 | 4.64× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,755.4 | 808.6 | 4.64× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,380.1 | 1,157.0 | 4.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,063.6 | 871.4 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,179.4 | 467.1 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| ptp | 1,024 elements | 1,544.8 | 330.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,856.2 | 1,464.6 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 520.5 | 4.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,085.8 | 871.1 | 4.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,067.7 | 866.9 | 4.69× faster |
| Arguments: var correction | 512 × 3, float64 | 13,200.0 | 2,808.3 | 4.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 723.0 | 153.8 | 4.70× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,283.3 | 2,825.0 | 4.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,403.6 | 722.7 | 4.71× faster |
| prod | 1,024 elements | 2,156.9 | 457.7 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.1 | 1,291.7 | 4.73× faster |
| bincount | 1,024 elements | 1,555.5 | 328.9 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 728.8 | 154.0 | 4.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,175.0 | 2,781.3 | 4.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,507.0 | 740.2 | 4.74× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,004.7 | 2,948.9 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D vector subtraction | existing row, tuple as right operand | 443.9 | 93.3 | 4.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,241.6 | 470.9 | 4.76× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,579.2 | 541.7 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.7 | 94.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,228.7 | 886.7 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.3 | 91.4 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.5 | 541.0 | 4.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,138.7 | 866.2 | 4.78× faster |
| full | 3 elements | 490.5 | 102.5 | 4.79× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,639.6 | 2,850.0 | 4.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,382.7 | 497.7 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 448.1 | 93.5 | 4.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,873.5 | 807.9 | 4.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.8 | 93.8 | 4.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| Arguments: std correction | 512 × 3, float64 | 13,660.4 | 2,847.9 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,604.0 | 542.0 | 4.80× faster |
| broadcast shapes | 1,024 elements | 771.0 | 160.4 | 4.81× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,634.5 | 8,658.9 | 4.81× faster |
| broadcast shapes | 3 elements | 771.9 | 160.3 | 4.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,795.8 | 2,864.6 | 4.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,308.0 | 270.6 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 500.0 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 438.2 | 90.6 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| matmul | 3 elements | 514.5 | 106.2 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 541.5 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 1,002.1 | 4.85× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.4 | 92.2 | 4.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 583.0 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 582.9 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 1,687.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,879.7 | 796.7 | 4.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,502.8 | 718.1 | 4.88× faster |
| full like | 3 elements | 601.0 | 122.9 | 4.89× faster |
| Output reuse: greater | 512 × 3, float64 | 914.1 | 186.7 | 4.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 915.4 | 186.9 | 4.90× faster |
| Output reuse: less | 512 × 3, float64 | 915.0 | 186.8 | 4.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 915.2 | 186.5 | 4.91× faster |
| 2D vector addition | existing row, tuple as left operand | 451.0 | 91.9 | 4.91× faster |
| Output reuse: equal | 512 × 3, float64 | 916.7 | 186.7 | 4.91× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 172,825.9 | 35,191.2 | 4.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 458.0 | 4.91× faster |
| moveaxis | 1 × 3 | 1,589.2 | 323.3 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,666.5 | 542.0 | 4.92× faster |
| moveaxis | 16 × 64 | 1,587.3 | 322.6 | 4.92× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 676,740.2 | 137,485.4 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,667.0 | 541.5 | 4.93× faster |
| where | 3 elements | 522.3 | 106.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,525.9 | 2,136.1 | 4.93× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 1,708.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,666.5 | 541.0 | 4.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.0 | 667.0 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,265.5 | 256.4 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.4 | 95.1 | 4.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,875.0 | 2,000.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,291.0 | 666.0 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.4 | 95.4 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.1 | 93.1 | 4.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 736.5 | 148.5 | 4.96× faster |
| 3D vector addition | existing row, tuple as right operand | 471.8 | 95.1 | 4.96× faster |
| argsort | 64 × 64, bool, strided axis 0 | 29,786.7 | 6,003.2 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 583.5 | 4.96× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 329.2 | 4.97× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,676.6 | 1,946.6 | 4.97× faster |
| fromiter | 1,024 elements | 11,808.0 | 2,375.1 | 4.97× faster |
| Array method: sum | 3 elements | 381.1 | 76.6 | 4.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,918.3 | 786.8 | 4.98× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,520.6 | 3,911.6 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 459.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,604.5 | 520.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.6 | 94.7 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.3 | 92.3 | 5.02× faster |
| remainder | 1,024 elements | 5,226.3 | 1,040.9 | 5.02× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 654.7 | 130.3 | 5.02× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 678.4 | 134.9 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 2,000.0 | 5.03× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 680.0 | 135.1 | 5.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,603.7 | 715.5 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 520.5 | 5.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,122.9 | 420.9 | 5.04× faster |
| mod | 1,024 elements | 5,248.0 | 1,040.5 | 5.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.4 | 93.6 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 841.6 | 166.6 | 5.05× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,934.8 | 580.7 | 5.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,470.9 | 883.5 | 5.06× faster |
| repeat | 3 elements | 556.8 | 110.0 | 5.06× faster |
| stack | 3 elements | 1,222.5 | 241.5 | 5.06× faster |
| Output reuse: hypot | 8 × 3, float64 | 393.7 | 77.7 | 5.07× faster |
| 3D vector addition | existing row, tuple as left operand | 475.0 | 93.6 | 5.07× faster |
| zeros like | 1,024 elements | 816.6 | 160.7 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| all | 1,024 elements | 1,485.7 | 291.9 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,667.0 | 916.0 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,997.9 | 5,887.5 | 5.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,647.8 | 715.7 | 5.10× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,226.5 | 3,755.1 | 5.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 542.0 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 542.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,374.8 | 653.3 | 5.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,582.8 | 885.4 | 5.18× faster |
| zeros like: dtype=int | 512 elements | 862.5 | 166.6 | 5.18× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,507.6 | 677.3 | 5.18× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,656.5 | 702.6 | 5.20× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,999.2 | 2,881.2 | 5.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,613.3 | 885.7 | 5.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 319.7 | 61.3 | 5.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 583.0 | 5.22× faster |
| integer operator.matmul | 3 elements, int64 | 493.2 | 94.4 | 5.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,521.0 | 291.0 | 5.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,583.5 | 875.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,584.0 | 875.0 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,591.7 | 5,837.5 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,823.9 | 537.6 | 5.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 583.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 582.9 | 5.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,822.5 | 537.1 | 5.26× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 605.4 | 115.2 | 5.26× faster |
| 2D vector cross product | pre-existing rows | 298.8 | 56.8 | 5.26× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 135.4 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| Output reuse: stack | 8 × 3, float64 | 1,487.8 | 281.9 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| integer divide | 1,024 elements, int64 | 1,583.9 | 299.9 | 5.28× faster |
| sum | 1,024 elements | 1,047.6 | 198.1 | 5.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,374.7 | 637.9 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,197.3 | 414.5 | 5.30× faster |
| integer true divide | 1,024 elements, int64 | 1,585.3 | 298.6 | 5.31× faster |
| clip | 1,024 elements | 1,876.1 | 353.3 | 5.31× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 662.6 | 124.7 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 583.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.5 | 500.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,666.5 | 875.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,334.0 | 250.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,334.0 | 250.0 | 5.34× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,373.9 | 630.7 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,614.6 | 301.5 | 5.36× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,618.1 | 302.1 | 5.36× faster |
| flatnonzero | 1,024 elements | 2,631.9 | 491.1 | 5.36× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,612.8 | 300.9 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,833.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 458.0 | 5.37× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,158.3 | 6,177.1 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,206.9 | 224.3 | 5.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 270.5 | 5.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,465.5 | 271.6 | 5.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,812.5 | 520.5 | 5.40× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,630.9 | 301.4 | 5.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 363.8 | 67.2 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| Output reuse: greater | 8 × 3, float64 | 364.6 | 67.3 | 5.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,354.5 | 250.0 | 5.42× faster |
| Output reuse: greater equal | 8 × 3, float64 | 364.7 | 67.3 | 5.42× faster |
| Output reuse: less | 8 × 3, float64 | 364.2 | 67.2 | 5.42× faster |
| nonzero | 1,024 elements | 2,380.1 | 439.1 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 436.2 | 80.4 | 5.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 364.6 | 67.2 | 5.43× faster |
| meshgrid | two 3-element vectors | 5,803.9 | 1,069.0 | 5.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,562.5 | 287.5 | 5.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 435.9 | 80.1 | 5.44× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,395.6 | 623.8 | 5.44× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.2 | 80.1 | 5.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,441.6 | 6,135.4 | 5.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 500.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,226.1 | 773.4 | 5.46× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 437.8 | 80.1 | 5.47× faster |
| Output reuse: equal | 8 × 3, float64 | 364.7 | 66.7 | 5.47× faster |
| random.randint | 1,024 elements | 8,407.3 | 1,536.4 | 5.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,355.6 | 247.3 | 5.48× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 137.5 | 5.49× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,479.2 | 269.6 | 5.49× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 83.5 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,226.7 | 768.7 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,428.0 | 984.8 | 5.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,102.0 | 381.3 | 5.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 291.0 | 5.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,822.9 | 508.4 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,405.1 | 973.0 | 5.56× faster |
| broadcast to | 1,024 elements | 1,392.0 | 250.1 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,619.4 | 649.2 | 5.58× faster |
| amax | 1,024 elements | 916.0 | 164.1 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,395.5 | 250.0 | 5.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.0 | 500.0 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| amin | 1,024 elements | 916.7 | 164.2 | 5.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.7 | 368.7 | 5.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,598.4 | 284.8 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| argwhere | 1,024 elements | 3,758.9 | 669.5 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 541.5 | 5.62× faster |
| broadcast to | 3 elements | 1,401.9 | 249.4 | 5.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,812.5 | 500.0 | 5.62× faster |
| interp.unordered | 1,024 elements | 51,902.1 | 9,220.7 | 5.63× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,184.1 | 209.8 | 5.64× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,642.7 | 28,978.3 | 5.65× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,262.5 | 400.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 197,624.6 | 34,802.2 | 5.68× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,187.5 | 560.4 | 5.69× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,445.8 | 605.1 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.5 | 270.5 | 5.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,373.7 | 590.5 | 5.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 459.0 | 5.72× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,560.1 | 622.2 | 5.72× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 575.8 | 100.6 | 5.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 125.0 | 5.73× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 125.0 | 5.73× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,690.1 | 818.0 | 5.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.2 | 650.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| linspace: dtype=float64 | 512 samples | 2,995.8 | 520.8 | 5.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 329.8 | 57.3 | 5.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,371.9 | 585.6 | 5.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,394.9 | 589.2 | 5.76× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,174.7 | 550.8 | 5.76× faster |
| tile | 1,024 elements | 1,902.1 | 329.8 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 1,833.0 | 5.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 458.0 | 5.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 329.8 | 57.0 | 5.79× faster |
| Output reuse: stack | 512 × 3, float64 | 6,086.5 | 1,050.6 | 5.79× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 172,783.3 | 29,781.6 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 416.0 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 459.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.5 | 458.0 | 5.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 458.0 | 5.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 458.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 500.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,506.0 | 599.6 | 5.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 270.5 | 5.85× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,200.0 | 204.8 | 5.86× faster |
| split | 1,024 elements | 3,840.9 | 655.4 | 5.86× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,444.4 | 586.7 | 5.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,336.9 | 227.5 | 5.88× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 172,969.5 | 29,417.8 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 333.0 | 5.88× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,619.1 | 9,618.2 | 5.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 994.8 | 168.6 | 5.90× faster |
| array split | 1,024 elements | 3,530.1 | 597.8 | 5.91× faster |
| argsort | 3 elements, non-monotonic | 714.5 | 120.9 | 5.91× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 996.4 | 168.6 | 5.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 312.5 | 5.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 350.0 | 5.92× faster |
| Array method: any | 1,024 elements | 1,137.5 | 192.0 | 5.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 420.3 | 70.9 | 5.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,668.8 | 281.2 | 5.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 420.5 | 70.8 | 5.94× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 279.1 | 5.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,964.2 | 663.1 | 5.98× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 422.6 | 70.6 | 5.99× faster |
| in-place left shift | 3 elements | 500.0 | 83.5 | 5.99× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 422.4 | 70.4 | 6.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 421.7 | 70.2 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 438.1 | 72.9 | 6.01× faster |
| searchsorted | 3 elements | 579.6 | 96.4 | 6.01× faster |
| rad2deg | 1,024 elements | 1,270.5 | 211.1 | 6.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,656.2 | 275.0 | 6.02× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.2 | 72.3 | 6.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,327.1 | 219.9 | 6.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,195.3 | 197.6 | 6.05× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,474.2 | 573.8 | 6.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,041.0 | 667.0 | 6.06× faster |
| isneginf | 1,024 elements | 1,138.3 | 187.7 | 6.06× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,430.9 | 564.9 | 6.07× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 433.7 | 71.4 | 6.07× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,546.7 | 11,943.2 | 6.07× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 158.3 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 499.9 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,521.0 | 250.0 | 6.08× faster |
| inner | 3 elements | 471.4 | 77.4 | 6.09× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,793.5 | 457.6 | 6.10× faster |
| around | 3 elements | 611.1 | 100.1 | 6.10× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,672.4 | 2,239.0 | 6.11× faster |
| operator.matmul | 3 elements | 511.8 | 83.7 | 6.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,141.7 | 1,166.7 | 6.12× faster |
| take | 3 elements | 598.9 | 97.7 | 6.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 897.5 | 146.2 | 6.14× faster |
| expand dims | 1,024 elements | 931.8 | 151.7 | 6.14× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 711.0 | 115.6 | 6.15× faster |
| deg2rad | 1,024 elements | 1,269.1 | 206.2 | 6.15× faster |
| expand dims | 3 elements | 931.9 | 151.3 | 6.16× faster |
| radians | 1,024 elements | 1,267.7 | 205.7 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 250.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.0 | 6.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,460.7 | 236.6 | 6.17× faster |
| degrees | 1,024 elements | 1,270.8 | 205.7 | 6.18× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,409.8 | 389.8 | 6.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,395.8 | 387.5 | 6.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,654.2 | 266.7 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,308.4 | 210.9 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 208.0 | 6.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,104.5 | 500.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,054.4 | 974.4 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,055.3 | 974.4 | 6.21× faster |
| hstack | 3 elements | 819.5 | 131.7 | 6.22× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,826.0 | 4,614.9 | 6.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,762.4 | 441.6 | 6.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,217.6 | 194.5 | 6.26× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,340.8 | 693.1 | 6.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 312.5 | 6.27× faster |
| split | 3 elements | 3,382.7 | 539.6 | 6.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 419.6 | 66.9 | 6.27× faster |
| Array method: mean | 3 elements | 1,199.1 | 191.1 | 6.27× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,329.1 | 530.5 | 6.28× faster |
| Output reuse: left shift | 8 × 3, int64 | 419.2 | 66.8 | 6.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 375.0 | 6.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 209.0 | 6.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 208.5 | 6.29× faster |
| argmax | 3 elements | 608.5 | 96.6 | 6.30× faster |
| array split | 3 elements | 3,066.9 | 486.5 | 6.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.5 | 208.0 | 6.31× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,964.6 | 1,579.1 | 6.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.0 | 6.33× faster |
| argmin | 3 elements | 610.6 | 96.4 | 6.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,959.0 | 625.0 | 6.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 322.3 | 50.8 | 6.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.5 | 6.39× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 189,857.8 | 29,683.2 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,108.4 | 483.3 | 6.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,483.9 | 541.3 | 6.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 375.0 | 6.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,064.9 | 165.2 | 6.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,479.3 | 537.9 | 6.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 250.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 877.0 | 134.9 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 856.3 | 131.5 | 6.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,354.5 | 208.0 | 6.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 839.5 | 128.9 | 6.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 880.2 | 135.1 | 6.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 459.0 | 6.54× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 196,715.9 | 30,075.7 | 6.54× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,731.9 | 415.7 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.5 | 6.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.9 | 320.8 | 6.61× faster |
| fabs | 1,024 elements | 1,284.2 | 193.8 | 6.63× faster |
| 3D vector dot product | pre-existing rows | 361.8 | 54.5 | 6.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,354.0 | 354.5 | 6.64× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,820.9 | 1,177.1 | 6.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 785.5 | 6.65× faster |
| linspace: dtype=int64 | 512 samples | 3,795.8 | 570.9 | 6.65× faster |
| dot | 3 elements | 362.9 | 54.5 | 6.66× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 819.2 | 122.7 | 6.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,183.1 | 176.8 | 6.69× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,550.8 | 29,516.4 | 6.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,637.5 | 1,290.4 | 6.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,941.7 | 588.5 | 6.70× faster |
| 2D vector dot product | pre-existing rows | 360.7 | 53.7 | 6.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 823.6 | 122.4 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 334.0 | 6.74× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,083.4 | 160.8 | 6.74× faster |
| diagflat | 32 elements | 2,560.9 | 378.5 | 6.77× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,200.0 | 325.0 | 6.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 187.5 | 6.78× faster |
| ones | 3 elements | 540.9 | 79.8 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,187.5 | 320.9 | 6.82× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,566.6 | 375.0 | 6.84× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 200,403.6 | 29,257.9 | 6.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 875.0 | 6.86× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,956.5 | 28,979.5 | 6.87× faster |
| Output reuse: radians | 512 × 3, float64 | 1,715.0 | 248.1 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 292.0 | 6.92× faster |
| mean | 1,024 elements | 1,597.8 | 230.8 | 6.92× faster |
| round | 3 elements | 583.1 | 83.8 | 6.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,152.5 | 737.6 | 6.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 417.0 | 6.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.5 | 648.8 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 375.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 250.0 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 250.0 | 7.00× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,600.3 | 228.5 | 7.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,667.0 | 666.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 416.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,630.2 | 28,087.1 | 7.04× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,605.1 | 227.7 | 7.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,645.5 | 375.0 | 7.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,708.0 | 666.5 | 7.06× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 627.1 | 7.12× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.9 | 240.4 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 292.0 | 7.13× faster |
| Arguments: unique options | 512 elements | 20,168.8 | 2,825.0 | 7.14× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,399.1 | 475.6 | 7.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.0 | 500.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| Output reuse: sum | 8 × 3, float64 | 1,102.6 | 152.6 | 7.23× faster |
| squared length | 3 elements | 383.7 | 53.0 | 7.24× faster |
| linspace: dtype=bool | 512 samples | 3,379.1 | 466.7 | 7.24× faster |
| 3D vector squared length | pre-existing rows | 384.2 | 53.0 | 7.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,438.3 | 473.1 | 7.27× faster |
| unique: return index | 8 elements | 2,637.5 | 362.5 | 7.28× faster |
| isclose | 1,024 elements | 9,744.9 | 1,338.3 | 7.28× faster |
| Output reuse: all | 512 × 3, float64 | 4,458.3 | 610.4 | 7.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,057.0 | 692.3 | 7.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,060.6 | 692.5 | 7.31× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.8 | 54.7 | 7.31× faster |
| 2D vector squared length | pre-existing rows | 383.9 | 52.3 | 7.34× faster |
| ones like | 3 elements | 720.8 | 97.9 | 7.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 209.0 | 7.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,625.0 | 625.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,625.0 | 625.0 | 7.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,453.3 | 730.5 | 7.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.6 | 48.8 | 7.47× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 406.9 | 54.4 | 7.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 417.0 | 7.49× faster |
| allclose | 1,024 elements | 10,710.4 | 1,424.9 | 7.52× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 167,793.0 | 22,260.5 | 7.54× faster |
| unique: return index | 512 elements | 13,462.5 | 1,785.4 | 7.54× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,147.3 | 152.1 | 7.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,145.5 | 416.0 | 7.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,461.3 | 457.7 | 7.56× faster |
| argmin | 1,024 elements | 1,293.3 | 171.0 | 7.56× faster |
| linspace: dtype=int64 | 8 samples | 2,995.9 | 395.8 | 7.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,569.5 | 735.4 | 7.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 952.1 | 125.0 | 7.62× faster |
| linspace: dtype=float64 | 8 samples | 2,570.8 | 337.5 | 7.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 459.0 | 7.63× faster |
| isposinf | 1,024 elements | 1,454.9 | 190.7 | 7.63× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 1,577.0 | 7.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,270.5 | 166.0 | 7.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 4,117.3 | 536.9 | 7.67× faster |
| Output reuse: amax | 8 × 3, float64 | 1,171.5 | 152.7 | 7.67× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,766.5 | 360.6 | 7.67× faster |
| outer | 3 elements | 1,099.7 | 143.2 | 7.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,156.0 | 150.5 | 7.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 563.2 | 73.2 | 7.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,937.5 | 250.0 | 7.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 250.0 | 7.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,838.3 | 879.8 | 7.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 375.0 | 7.78× faster |
| Arguments: interp period | 8 elements | 5,414.3 | 695.9 | 7.78× faster |
| cumsum | 3 elements | 852.9 | 109.5 | 7.79× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,521.3 | 4,289.9 | 7.81× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 199,815.5 | 25,561.0 | 7.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 458.0 | 7.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 250.0 | 7.83× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 199,829.0 | 25,500.0 | 7.84× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,771.0 | 1,500.0 | 7.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 167.0 | 7.86× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 568,576.9 | 72,251.5 | 7.87× faster |
| Output reuse: round | 8 × 3, float64 | 565.1 | 71.3 | 7.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,312.5 | 541.0 | 7.97× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,606.2 | 2,579.2 | 7.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 208.0 | 8.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,084.9 | 135.3 | 8.02× faster |
| outer | 1,024 elements | 8,566.8 | 1,064.5 | 8.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,481.0 | 184.0 | 8.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 375.0 | 8.05× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 200,378.2 | 24,860.7 | 8.06× faster |
| take | 1,024 elements | 2,904.7 | 360.2 | 8.06× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 202,192.8 | 24,868.0 | 8.13× faster |
| random.uniform | 3 elements | 1,088.0 | 133.7 | 8.14× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,766.8 | 339.6 | 8.15× faster |
| squared distance | 3 elements | 622.7 | 76.4 | 8.15× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,121.4 | 260.0 | 8.16× faster |
| 3D vector squared distance | pre-existing rows | 625.3 | 76.6 | 8.16× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 288,590.4 | 35,341.5 | 8.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,709.0 | 209.0 | 8.18× faster |
| isneginf | 3 elements | 796.5 | 97.3 | 8.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,458.3 | 300.0 | 8.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 208.0 | 8.21× faster |
| linspace: endpoint=False | 512 samples | 2,645.8 | 320.9 | 8.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 333.0 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 333.0 | 8.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,803.1 | 460.4 | 8.26× faster |
| var | 1,024 elements | 5,183.3 | 627.1 | 8.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 417.0 | 8.29× faster |
| Output reuse: amin | 8 × 3, float64 | 1,173.1 | 141.1 | 8.31× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,462.5 | 295.9 | 8.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,395.5 | 167.0 | 8.36× faster |
| cross | 1,024 × 3 | 14,942.5 | 1,788.0 | 8.36× faster |
| linspace: retstep=True | 512 samples | 2,891.6 | 345.8 | 8.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,845.9 | 339.6 | 8.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,258.3 | 150.0 | 8.39× faster |
| zeros like | 3 elements | 635.9 | 75.8 | 8.39× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,683.1 | 200.6 | 8.39× faster |
| std | 1,024 elements | 5,487.4 | 654.0 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 621.3 | 73.8 | 8.42× faster |
| indices | 2 × 2 | 1,517.6 | 179.0 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 500.0 | 8.50× faster |
| linspace: dtype=bool | 8 samples | 2,735.4 | 320.8 | 8.53× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,508.4 | 645.8 | 8.53× faster |
| cumprod | 3 elements | 812.4 | 95.0 | 8.55× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,106.3 | 129.1 | 8.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 955.0 | 111.2 | 8.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,717.1 | 199.9 | 8.59× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,822.4 | 442.4 | 8.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 375.0 | 8.67× faster |
| diagflat | 3 elements | 2,257.8 | 260.2 | 8.68× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,770.0 | 1,464.4 | 8.72× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 392.5 | 45.0 | 8.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 334.0 | 8.73× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 392.3 | 44.7 | 8.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 208.0 | 8.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 375.0 | 8.83× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,791.5 | 1,334.0 | 8.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,114.9 | 125.8 | 8.86× faster |
| linspace: endpoint=False | 8 samples | 2,216.6 | 250.0 | 8.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,120.5 | 126.0 | 8.89× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 804.7 | 90.4 | 8.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,783.7 | 649.1 | 8.91× faster |
| linspace: retstep=True | 8 samples | 2,454.2 | 275.0 | 8.92× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,028.9 | 114.8 | 8.96× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,113.6 | 234.8 | 9.00× faster |
| interp.periodic | 3 elements | 5,163.3 | 572.0 | 9.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 620.8 | 9.04× faster |
| Output reuse: any | 512 × 3, float64 | 4,122.4 | 455.4 | 9.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,172.9 | 2,225.0 | 9.07× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,707.9 | 297.3 | 9.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 876.0 | 95.6 | 9.16× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,268.0 | 138.3 | 9.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 209.0 | 9.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 458.0 | 9.19× faster |
| 3D vector distance | pre-existing rows | 945.2 | 102.4 | 9.23× faster |
| ptp | 3 elements | 1,365.9 | 147.9 | 9.24× faster |
| distance | 3 elements | 947.0 | 102.3 | 9.26× faster |
| Output reuse: logical xor | 8 × 3, float64 | 870.2 | 93.0 | 9.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,840.3 | 302.1 | 9.40× faster |
| prod | 3 elements | 851.5 | 90.5 | 9.41× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,088.0 | 115.5 | 9.42× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,703.5 | 286.6 | 9.43× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,283.5 | 135.9 | 9.44× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 131,062.1 | 13,876.0 | 9.45× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,440.9 | 152.1 | 9.47× faster |
| any | 3 elements | 1,110.7 | 117.0 | 9.49× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,104.1 | 116.0 | 9.52× faster |
| 2D vector distance | pre-existing rows | 940.9 | 98.8 | 9.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 229.2 | 9.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.3 | 225.0 | 9.59× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,184.2 | 123.1 | 9.62× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,502.7 | 155.9 | 9.64× faster |
| nansum | 1,024 elements, finite/NaN | 4,188.3 | 433.3 | 9.67× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,608.6 | 1,200.1 | 9.67× faster |
| linspace | 1,024 elements | 3,008.7 | 308.4 | 9.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,102.1 | 316.6 | 9.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.5 | 416.5 | 9.80× faster |
| clip | 3 elements | 1,151.1 | 116.4 | 9.89× faster |
| Output reuse: take | 512 × 3, float64 | 3,846.4 | 388.2 | 9.91× faster |
| Output reuse: logical or | 8 × 3, float64 | 876.4 | 88.2 | 9.94× faster |
| Array method: all | 3 elements | 654.4 | 65.8 | 9.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,568.8 | 157.4 | 9.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,229.5 | 625.0 | 9.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 625.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,250.0 | 625.0 | 10.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,159.6 | 115.8 | 10.01× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,291.0 | 625.0 | 10.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,565.4 | 155.3 | 10.08× faster |
| Output reuse: take | 8 × 3, float64 | 980.9 | 97.1 | 10.10× faster |
| isposinf | 3 elements | 1,019.2 | 100.4 | 10.15× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,709.7 | 9,793.1 | 10.18× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,184.8 | 14,865.3 | 10.24× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,633.8 | 159.5 | 10.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,618.7 | 1,225.0 | 10.30× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,077.7 | 14,608.2 | 10.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,279.2 | 1,170.9 | 10.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,289.5 | 1,170.8 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,604.0 | 625.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,625.0 | 625.0 | 10.60× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,615.3 | 151.8 | 10.64× faster |
| roll | 1,024 elements | 3,532.7 | 331.9 | 10.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,649.2 | 154.3 | 10.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,664.4 | 154.6 | 10.77× faster |
| sum | 3 elements | 848.0 | 77.5 | 10.94× faster |
| linalg.norm | 3 elements | 675.3 | 61.7 | 10.94× faster |
| 3D vector length (norm) | pre-existing rows | 676.6 | 61.7 | 10.97× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,660.0 | 4,431.3 | 10.98× faster |
| amin | 3 elements | 819.7 | 74.4 | 11.02× faster |
| amax | 3 elements | 823.9 | 74.7 | 11.03× faster |
| 2D vector length (norm) | pre-existing rows | 674.8 | 60.7 | 11.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,640.5 | 147.1 | 11.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,542.0 | 584.0 | 11.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,562.5 | 584.0 | 11.24× faster |
| squared length | 16,384 values, stepped bool | 5,452.6 | 483.5 | 11.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,304.2 | 645.8 | 11.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,575.5 | 138.3 | 11.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,031.4 | 90.2 | 11.43× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,719.7 | 408.5 | 11.55× faster |
| random.randint | 3 elements | 2,193.3 | 188.6 | 11.63× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,242.4 | 105.0 | 11.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,026.4 | 86.1 | 11.92× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,154.4 | 12,698.6 | 11.98× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,183.7 | 12,672.9 | 12.01× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,061.4 | 12,508.5 | 12.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,006.2 | 1,233.4 | 12.17× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,473.0 | 120.9 | 12.18× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,082.3 | 12,470.8 | 12.20× faster |
| interp | 1,024 elements | 4,964.7 | 406.0 | 12.23× faster |
| mean | 3 elements | 1,388.8 | 110.8 | 12.53× faster |
| any | 1,024 elements | 1,488.7 | 118.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,834.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.5 | 12.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 458.0 | 12.83× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,929.8 | 149.8 | 12.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,937.0 | 459.0 | 12.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 250.0 | 13.00× faster |
| linalg.det | 3 × 3 | 1,439.1 | 110.3 | 13.05× faster |
| determinant | 3 × 3 | 1,442.5 | 110.5 | 13.05× faster |
| Output reuse: mean | 8 × 3, float64 | 2,012.4 | 153.6 | 13.10× faster |
| all | 3 elements | 1,070.4 | 81.6 | 13.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,226.1 | 168.6 | 13.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 250.0 | 13.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 763.9 | 57.0 | 13.40× faster |
| Output reuse: clip | 8 × 3, float64 | 1,160.8 | 86.4 | 13.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,226.2 | 165.5 | 13.45× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,902.0 | 2,287.5 | 13.51× faster |
| sum | 128 values, packed bool | 1,265.1 | 93.2 | 13.57× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,742.7 | 128.0 | 13.61× faster |
| sum | 16,384 values, packed bool | 4,753.0 | 347.9 | 13.66× faster |
| argwhere | 3 elements | 1,260.8 | 91.8 | 13.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,291.0 | 458.0 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,292.0 | 458.0 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,312.5 | 458.0 | 13.78× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,463.2 | 105.6 | 13.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,354.0 | 458.0 | 13.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,454.2 | 2,262.5 | 13.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 133.4 | 13.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 250.0 | 14.00× faster |
| tile | 3 elements | 1,626.7 | 115.6 | 14.07× faster |
| unique: return counts | 8 elements | 4,350.0 | 308.4 | 14.11× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,384.7 | 4,185.1 | 14.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.5 | 375.0 | 14.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,959.0 | 208.0 | 14.23× faster |
| normalize | 3 elements | 1,064.6 | 74.7 | 14.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,064.1 | 143.9 | 14.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,491.7 | 520.8 | 14.38× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,689.1 | 185.8 | 14.47× faster |
| linspace | 3 elements | 2,303.3 | 158.6 | 14.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 209.0 | 14.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,458.0 | 375.0 | 14.55× faster |
| 2D vector normalization | pre-existing rows | 1,092.7 | 73.9 | 14.79× faster |
| 3D vector normalization | pre-existing rows | 1,100.2 | 74.4 | 14.79× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,042.2 | 137.9 | 14.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,968.7 | 2,287.5 | 14.85× faster |
| roll | 3 elements | 3,329.6 | 222.8 | 14.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,254.1 | 2,262.5 | 15.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 209.0 | 15.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,771.0 | 375.0 | 15.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,229.5 | 208.5 | 15.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,315.8 | 149.1 | 15.53× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,433.1 | 91.5 | 15.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,497.4 | 154.6 | 16.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,049.9 | 1,670.8 | 16.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,417.0 | 334.0 | 16.22× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,104.1 | 1,670.8 | 16.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,704.2 | 412.5 | 16.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,864.5 | 421.8 | 16.27× faster |
| Output reuse: var | 8 × 3, float64 | 5,006.8 | 307.0 | 16.31× faster |
| Arguments: unique equal nan | 8 elements | 4,229.7 | 258.6 | 16.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,750.8 | 1,692.6 | 16.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 209.0 | 16.55× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,705.3 | 767.3 | 16.56× faster |
| Arguments: unique options | 8 elements | 7,418.0 | 447.1 | 16.59× faster |
| random.seed | seed value | 1,520.8 | 90.4 | 16.82× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.0 | 292.0 | 16.98× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,018.8 | 1,645.8 | 17.02× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,156.2 | 1,645.9 | 17.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 993.0 | 57.9 | 17.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.5 | 291.0 | 17.32× faster |
| nanmax | 3 elements, finite/NaN | 1,530.1 | 88.3 | 17.33× faster |
| nanmin | 3 elements, finite/NaN | 1,540.1 | 88.6 | 17.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,833.0 | 334.0 | 17.46× faster |
| Output reuse: std | 8 × 3, float64 | 5,332.2 | 302.9 | 17.60× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,256.7 | 615.0 | 18.30× faster |
| Array protocol: contains | 3 int64 elements | 955.6 | 52.1 | 18.34× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,172.2 | 279.8 | 18.49× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.5 | 292.0 | 18.69× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,387.5 | 1,404.2 | 18.79× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,452.0 | 1,400.0 | 18.89× faster |
| Arguments: var correction | 8 × 3, float64 | 5,079.4 | 264.2 | 19.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,882.0 | 149.1 | 19.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,645.5 | 292.0 | 19.33× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,860.4 | 1,383.3 | 19.42× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,839.5 | 1,379.2 | 19.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,493.7 | 679.2 | 19.87× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,252.5 | 501.8 | 20.43× faster |
| unique: return counts | 512 elements | 7,366.6 | 345.8 | 21.30× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,069.3 | 237.5 | 21.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,449.4 | 255.2 | 21.35× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,287.2 | 102.9 | 22.23× faster |
| Arguments: std correction | 8 × 3, float64 | 5,372.5 | 239.9 | 22.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,364.1 | 237.5 | 22.59× faster |
| unique | 3 elements | 3,583.5 | 153.9 | 23.28× faster |
| nansum | 3 elements, finite/NaN | 2,152.2 | 91.9 | 23.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,660.6 | 147.6 | 24.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,064.3 | 163.7 | 24.83× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,876.9 | 149.3 | 25.97× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,195.3 | 156.1 | 26.88× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,852.1 | 6,310.4 | 27.23× faster |
| unique | 1,024 elements | 13,577.5 | 484.8 | 28.01× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,907.5 | 1,337.1 | 28.35× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,422.1 | 360.7 | 28.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,552.6 | 524.9 | 29.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,964.6 | 585.4 | 30.69× faster |
| unique: axis=0, return index | 8 × 2 | 12,800.0 | 408.3 | 31.35× faster |
| unique: axis=0, return counts | 512 × 2 | 126,854.2 | 3,912.5 | 32.42× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,027.2 | 852.3 | 32.88× faster |
| unique: axis=0, return counts | 8 × 2 | 14,541.7 | 425.0 | 34.22× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,920.8 | 4,104.2 | 34.34× faster |
| isclose | 3 elements | 7,443.4 | 192.1 | 38.75× faster |
| std | 3 elements | 4,730.5 | 121.9 | 38.81× faster |
| unique: axis=0, return index | 512 × 2 | 133,562.5 | 3,416.6 | 39.09× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,100.1 | 1,377.1 | 44.37× faster |
| var | 3 elements | 4,412.7 | 93.5 | 47.19× faster |
| allclose | 3 elements | 8,360.3 | 123.0 | 67.97× faster |
| 3D vector cross product | pre-existing rows | 9,541.1 | 79.5 | 120.01× faster |
| cross | 3 elements | 9,656.0 | 79.8 | 121.00× faster |
| Array protocol: repr | 3 int64 elements | 10,067.7 | 81.8 | 123.08× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,351.9 | 132.6 | 191.19× faster |
| coplanar | 4 points | 11,796.0 | 49.8 | 236.87× faster |
| coplanar | 1,024 points | 700,687.7 | 1,084.2 | 646.27× faster |
| get vector math | Python setting | — | 41.6 | — |
| set vector math | Python setting | — | 40.8 | — |
| vector math | Python setting | — | 755.5 | — |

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
