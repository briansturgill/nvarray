# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-21 10:57 MST on **bill**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2360/2437**
Output reuse at or above 2.0× NumPy: **484/620**
Median nvarray vs NumPy: **3.34× faster** · Average nvarray vs NumPy: **5.60× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,682.5 | 66,683.8 | 18.11× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,914.5 | 59,726.7 | 15.26× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 187,813.4 | 688,499.9 | 3.67× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 187,292.4 | 656,936.1 | 3.51× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 179,913.8 | 521,803.5 | 2.90× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,704.8 | 10,640.2 | 2.87× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 185,158.4 | 519,295.0 | 2.80× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,768.3 | 9,884.2 | 2.62× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,171.6 | 9,718.9 | 2.33× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,680.3 | 8,348.4 | 2.27× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 957.8 | 2,170.7 | 2.27× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 167,872.6 | 370,992.5 | 2.21× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 167,470.6 | 357,966.3 | 2.14× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 943.4 | 1,978.9 | 2.10× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,738.8 | 7,760.6 | 2.08× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,094.5 | 2,193.8 | 2.00× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,195.4 | 8,393.5 | 2.00× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,100.8 | 2,180.1 | 1.98× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,300.1 | 8,509.9 | 1.98× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 169,909.4 | 321,925.0 | 1.89× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,110.6 | 2,097.3 | 1.89× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 169,363.1 | 316,773.4 | 1.87× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 173,194.4 | 322,703.5 | 1.86× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 158,574.4 | 288,102.2 | 1.82× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 155,963.9 | 282,631.6 | 1.81× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 165,637.3 | 300,158.4 | 1.81× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,461.0 | 6,178.1 | 1.79× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,313.3 | 5,437.6 | 1.64× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,455.3 | 5,609.6 | 1.62× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,647.7 | 5,790.7 | 1.59× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,338.3 | 5,187.6 | 1.55× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 323,863.7 | 501,904.5 | 1.55× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,405.1 | 5,238.3 | 1.54× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,384.8 | 4,907.9 | 1.45× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,141.0 | 1,641.0 | 1.44× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,299.8 | 4,720.8 | 1.43× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,172.3 | 5,909.5 | 1.42× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,364.6 | 4,721.3 | 1.40× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,214.9 | 1,673.1 | 1.38× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,193.0 | 5,736.4 | 1.37× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,882.6 | 5,294.6 | 1.36× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,168.8 | 1,583.6 | 1.35× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,419.6 | 4,616.9 | 1.35× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 16,576.8 | 22,308.5 | 1.35× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 5,877.3 | 7,828.6 | 1.33× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,112.5 | 1,467.6 | 1.32× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,133.6 | 1,473.5 | 1.30× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,715.7 | 4,798.1 | 1.29× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,237.1 | 1,577.8 | 1.28× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,509.6 | 4,433.3 | 1.26× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,403.3 | 4,224.8 | 1.24× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 16,719.4 | 20,637.0 | 1.23× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,101.6 | 1,355.5 | 1.23× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,146.1 | 1,409.4 | 1.23× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,049.3 | 4,944.6 | 1.22× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,021.2 | 4,909.4 | 1.22× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,209.4 | 4,896.9 | 1.16× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 903,642.7 | 1,038,428.7 | 1.15× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,577.4 | 5,188.8 | 1.13× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 15,052.6 | 16,972.9 | 1.13× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 14,943.2 | 16,752.6 | 1.12× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 14,215.7 | 15,683.7 | 1.10× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 22,478.9 | 24,681.2 | 1.10× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,101.0 | 19,700.0 | 1.09× slower |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,928.2 | 10,487.2 | 1.06× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 15,601.0 | 16,463.1 | 1.06× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 35,150.5 | 36,850.6 | 1.05× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,700.0 | 19,601.0 | 1.05× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 35,701.0 | 37,000.0 | 1.04× slower |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 9,840.7 | 10,197.7 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 104.5 | 107.3 | 1.03× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 190.0 | 195.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 104.8 | 107.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 104.5 | 107.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 104.8 | 107.3 | 1.02× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 425,672.6 | 434,452.7 | 1.02× slower |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 190.0 | same speed |
| arctan2 | 1,024 elements | 14,682.7 | 14,563.2 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 78.3 | 77.6 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 16,550.0 | 16,370.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 78.5 | 77.5 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,450.5 | 25,100.0 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,643.6 | 8,524.4 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 128,036.0 | 126,192.7 | 1.01× faster |
| sinh | 1,024 elements | 11,071.2 | 10,905.7 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,350.5 | 51,550.5 | 1.02× faster |
| log10 | 1,024 elements | 8,305.1 | 8,167.9 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 22,810.1 | 22,421.8 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,601.0 | 51,601.0 | 1.02× faster |
| Arguments: asarray copy | 8 × 3, float64 | 177.0 | 173.5 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 9,363.4 | 9,161.4 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 12,400.4 | 12,094.7 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,700.5 | 19,100.0 | 1.03× faster |
| arcsinh | 1,024 elements | 17,557.8 | 16,996.8 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 15,000.0 | 1.03× faster |
| divmod | 1,024 elements | 9,500.1 | 9,189.2 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,099.9 | 20,401.0 | 1.03× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,286.9 | 7,041.4 | 1.03× faster |
| Array method: tolist | 3 elements | 213.7 | 206.0 | 1.04× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 27,823.4 | 26,779.4 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 9,425.6 | 9,043.1 | 1.04× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 20,619.1 | 19,777.3 | 1.04× faster |
| log1p | 1,024 elements | 6,552.8 | 6,283.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,601.0 | 20,699.9 | 1.04× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 14,895.5 | 14,236.2 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,916.4 | 11,383.9 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,101.0 | 19,201.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,650.0 | 15,900.0 | 1.05× faster |
| pow | 1,024 elements | 14,066.7 | 13,421.2 | 1.05× faster |
| power | 1,024 elements | 14,157.2 | 13,507.2 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 181.5 | 173.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 113,604.7 | 108,280.2 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,000.0 | 16,200.0 | 1.05× faster |
| sin out **Below 2.0×** | 512 elements | 3,380.1 | 3,220.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 26,209.4 | 24,889.4 | 1.05× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,044.4 | 8,568.6 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,999.9 | 15,100.0 | 1.06× faster |
| minimum | 35,937 × 1, float64 | 13,443.2 | 12,675.7 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.5 | 15,200.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 278.0 | 261.6 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 20,630.1 | 19,407.0 | 1.06× faster |
| arccos | 1,024 elements | 6,446.1 | 6,062.4 | 1.06× faster |
| arcsin | 1,024 elements | 6,373.1 | 5,990.1 | 1.06× faster |
| arctan | 1,024 elements | 6,280.3 | 5,897.6 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,500.0 | 18,300.0 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,500.0 | 1.07× faster |
| expm1 | 1,024 elements | 5,350.1 | 5,006.1 | 1.07× faster |
| exp | 1,024 elements | 5,408.3 | 5,054.8 | 1.07× faster |
| sin | 1,024 elements | 6,277.0 | 5,845.2 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,800.0 | 18,401.0 | 1.08× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 7,719.4 | 7,166.6 | 1.08× faster |
| Array method: transpose | 3 elements | 306.5 | 284.3 | 1.08× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,061,597.9 | 982,896.6 | 1.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 15,301.0 | 1.08× faster |
| Array method: transpose | 1,024 elements | 306.0 | 281.3 | 1.09× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 16,736.3 | 15,343.5 | 1.09× faster |
| tan | 1,024 elements | 8,115.7 | 7,412.7 | 1.09× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,800.0 | 18,850.6 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 190.0 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,650.0 | 18,650.5 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,500.0 | 14,900.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 14,500.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| cos | 1,024 elements | 6,545.2 | 5,881.8 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 105,428.4 | 94,574.2 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 412.2 | 365.6 | 1.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 14,100.0 | 1.13× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,687.6 | 6,790.9 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 86,959.1 | 76,813.7 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 340.8 | 300.5 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 13,400.0 | 1.13× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 8,306.1 | 7,291.6 | 1.14× faster |
| Array method: tobytes | 3 elements | 159.3 | 139.4 | 1.14× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 35,497.5 | 30,981.6 | 1.15× faster |
| Array method: reshape | 1,024 elements | 281.4 | 244.0 | 1.15× faster |
| log2 | 1,024 elements | 5,453.1 | 4,710.8 | 1.16× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 776.5 | 664.8 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 198.0 | 169.0 | 1.17× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 422.3 | 360.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,873.3 | 2,447.4 | 1.17× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 457.5 | 389.3 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 451.3 | 378.8 | 1.19× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,648.9 | 3,883.6 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| log | 1,024 elements | 5,397.8 | 4,491.8 | 1.20× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,093.9 | 19,054.0 | 1.21× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 456.0 | 375.8 | 1.21× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,505.1 | 7,831.5 | 1.21× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,796.2 | 3,895.0 | 1.23× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 479.3 | 388.5 | 1.23× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 548.8 | 444.3 | 1.24× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 479.3 | 385.3 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,600.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 489.8 | 390.8 | 1.25× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 590.0 | 468.8 | 1.26× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 539.3 | 427.3 | 1.26× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 248.3 | 195.0 | 1.27× faster |
| nvarray | 3 elements | 200.4 | 156.7 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,855.7 | 2,229.2 | 1.28× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,203.0 | 2,470.5 | 1.30× faster |
| Column-major output: add | 16 × 8, float64, transposed | 567.3 | 436.8 | 1.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,430.1 | 1,860.1 | 1.31× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,049.9 | 800.0 | 1.31× faster |
| Array method: reshape | 3 elements | 282.1 | 214.7 | 1.31× faster |
| zeros | 1,024 elements | 314.7 | 239.2 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,900.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 206.3 | 152.5 | 1.35× faster |
| Array method: ravel | 3 elements | 205.9 | 152.2 | 1.35× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 617.5 | 454.0 | 1.36× faster |
| nvarray | 1,024 elements | 302.3 | 222.1 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,594.3 | 1,171.0 | 1.36× faster |
| subtract | 1,024 elements | 709.9 | 516.7 | 1.37× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 725.5 | 528.0 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| sqrt | 1,024 elements | 1,085.7 | 789.3 | 1.38× faster |
| square | 3 elements | 436.0 | 316.8 | 1.38× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 344.0 | 249.8 | 1.38× faster |
| ceil | 1,024 elements | 626.0 | 449.5 | 1.39× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 740.5 | 530.3 | 1.40× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 705.5 | 504.8 | 1.40× faster |
| empty | 1,024 elements | 237.9 | 168.1 | 1.42× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,970.7 | 10,576.9 | 1.42× faster |
| floor | 1,024 elements | 646.7 | 455.6 | 1.42× faster |
| random.rand | 1,024 elements | 6,037.3 | 4,248.8 | 1.42× faster |
| zeros | 3 elements | 210.3 | 148.0 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| empty | 3 elements | 199.3 | 139.1 | 1.43× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,287.7 | 8,404.6 | 1.46× faster |
| float64 | scalar 1,024 | 194.8 | 133.0 | 1.46× faster |
| float64 | scalar 3 | 195.5 | 133.0 | 1.47× faster |
| isfinite | 1,024 elements | 621.3 | 414.8 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 9,851.2 | 6,565.1 | 1.50× faster |
| add | 3 elements | 386.0 | 256.2 | 1.51× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,173.3 | 2,762.5 | 1.51× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 11,832.7 | 7,787.1 | 1.52× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 370.8 | 243.5 | 1.52× faster |
| hypot | 1,024 elements | 9,289.1 | 6,061.9 | 1.53× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,013.2 | 9,794.4 | 1.53× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,402.3 | 912.0 | 1.54× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,183.5 | 1,415.5 | 1.54× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 710.0 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 630.0 | 1.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,280.0 | 820.0 | 1.56× faster |
| integer true divide | 1,024 elements, int64 | 2,561.2 | 1,640.7 | 1.56× faster |
| multiply | 3 elements | 388.6 | 248.8 | 1.56× faster |
| integer divide | 1,024 elements, int64 | 2,586.8 | 1,640.3 | 1.58× faster |
| divide | 1,024 elements | 917.5 | 581.2 | 1.58× faster |
| true divide | 1,024 elements | 919.1 | 581.7 | 1.58× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,037.0 | 1,922.0 | 1.58× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.0 | 890.0 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,735.8 | 1,718.8 | 1.59× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,889.2 | 8,075.4 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| subtract | 3 elements | 403.8 | 252.1 | 1.60× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 890.3 | 555.8 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,450.0 | 900.0 | 1.61× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 734.0 | 454.8 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 709.0 | 439.3 | 1.61× faster |
| integer add | 1,024 elements, int64 | 707.6 | 437.9 | 1.62× faster |
| sqrt out **Below 2.0×** | 512 elements | 830.0 | 510.0 | 1.63× faster |
| iterable | 1,024 elements | 178.8 | 109.0 | 1.64× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,447.5 | 882.3 | 1.64× faster |
| less | 1,024 elements | 582.4 | 354.0 | 1.65× faster |
| sinh | 3 elements | 461.3 | 280.0 | 1.65× faster |
| iterable | 3 elements | 183.0 | 111.0 | 1.65× faster |
| Array method: flatten | 3 elements | 294.0 | 175.6 | 1.67× faster |
| 3D vector addition | pre-existing rows | 410.6 | 244.8 | 1.68× faster |
| 2D vector addition | pre-existing rows | 411.4 | 243.5 | 1.69× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 494.3 | 292.3 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| integer negative | 1,024 elements, int64 | 644.2 | 380.6 | 1.69× faster |
| Array method: copy | 3 elements | 289.3 | 170.8 | 1.69× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 486.5 | 287.0 | 1.70× faster |
| 2D vector subtraction | pre-existing rows | 401.0 | 236.5 | 1.70× faster |
| 3D vector subtraction | pre-existing rows | 404.8 | 237.5 | 1.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 405.6 | 237.9 | 1.70× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 438,311.0 | 256,579.9 | 1.71× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,256.3 | 735.2 | 1.71× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,053.8 | 5,296.2 | 1.71× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,000.2 | 8,186.6 | 1.71× faster |
| Array method: astype | 1,024 elements | 896.8 | 522.4 | 1.72× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 643.0 | 374.3 | 1.72× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 582.0 | 338.3 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.5 | 277.5 | 1.73× faster |
| arctan2 | 3 elements | 415.9 | 240.0 | 1.73× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,121.1 | 1,797.3 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,949.3 | 1,696.9 | 1.74× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,662.8 | 11,286.9 | 1.74× faster |
| integer absolute | 1,024 elements, int64 | 690.7 | 396.4 | 1.74× faster |
| negative | 1,024 elements | 686.0 | 393.5 | 1.74× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 152,296.3 | 87,200.1 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 4,109.6 | 2,340.8 | 1.76× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 426.5 | 242.8 | 1.76× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,630.8 | 11,166.2 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 414.9 | 235.9 | 1.76× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 720.0 | 409.0 | 1.76× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.4 | 775.8 | 1.76× faster |
| integer operator.negative | 1,024 elements, int64 | 661.4 | 375.2 | 1.76× faster |
| expm1 | 3 elements | 445.8 | 252.8 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 151,130.1 | 85,534.6 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,650.4 | 1,500.0 | 1.77× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,122.3 | 1,762.1 | 1.77× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| integer floor divide | 3 elements, int64 | 422.1 | 237.1 | 1.78× faster |
| Column-major output: add | 16 × 8, int64, transposed | 568.0 | 319.0 | 1.78× faster |
| concatenate | 3 elements | 638.8 | 357.5 | 1.79× faster |
| integer remainder | 3 elements, int64 | 416.4 | 233.0 | 1.79× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 474,090.5 | 265,254.1 | 1.79× faster |
| radians | 3 elements | 340.3 | 190.3 | 1.79× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,441.4 | 805.5 | 1.79× faster |
| arcsinh | 3 elements | 447.8 | 249.8 | 1.79× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 586.5 | 326.8 | 1.79× faster |
| absolute | 1,024 elements | 642.5 | 357.2 | 1.80× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,428.5 | 793.8 | 1.80× faster |
| sin out **Below 2.0×** | 8 elements | 450.0 | 250.0 | 1.80× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 980.3 | 544.5 | 1.80× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 593.3 | 329.5 | 1.80× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 665.0 | 367.5 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 581.3 | 321.0 | 1.81× faster |
| minimum | 512 × 1, float64 | 690.3 | 380.8 | 1.81× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 748.0 | 411.0 | 1.82× faster |
| deg2rad | 3 elements | 350.8 | 192.5 | 1.82× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,441.8 | 6,810.9 | 1.83× faster |
| abs | 1,024 elements | 649.5 | 355.5 | 1.83× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 620.0 | 338.5 | 1.83× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 388,400.5 | 212,031.3 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,413.7 | 771.1 | 1.83× faster |
| random.uniform | 1,024 elements | 8,083.4 | 4,408.6 | 1.83× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,328.5 | 724.2 | 1.83× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 587.0 | 319.8 | 1.84× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 581.0 | 316.5 | 1.84× faster |
| degrees | 3 elements | 354.4 | 193.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,928.9 | 1,594.9 | 1.84× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 531.3 | 289.0 | 1.84× faster |
| integer mod | 3 elements, int64 | 431.2 | 234.5 | 1.84× faster |
| integer abs | 1,024 elements, int64 | 684.0 | 371.5 | 1.84× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.1 | 723.5 | 1.84× faster |
| equal | 1,024 elements | 570.2 | 309.5 | 1.84× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 543.5 | 294.8 | 1.84× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 547.3 | 296.8 | 1.84× faster |
| concatenate | 1,024 elements | 1,118.0 | 604.0 | 1.85× faster |
| rad2deg | 3 elements | 377.1 | 203.6 | 1.85× faster |
| log2 | 3 elements | 430.3 | 232.0 | 1.85× faster |
| frombuffer.writable | 3 elements | 298.0 | 160.3 | 1.86× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.5 | 708.6 | 1.86× faster |
| Column-major output: square | 16 × 8, float64, transposed | 556.5 | 298.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,215.6 | 650.8 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,223.8 | 655.1 | 1.87× faster |
| isscalar | 1,024 elements | 803.5 | 429.5 | 1.87× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 606.8 | 324.0 | 1.87× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 450.1 | 240.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,127.4 | 600.8 | 1.88× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 25,421.1 | 13,542.2 | 1.88× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 609.8 | 324.8 | 1.88× faster |
| empty like | 3 elements | 326.0 | 173.5 | 1.88× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,183.0 | 629.3 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 545.5 | 289.8 | 1.88× faster |
| arctan | 3 elements | 434.5 | 230.8 | 1.88× faster |
| arccos | 3 elements | 355.1 | 188.1 | 1.89× faster |
| less equal | 1,024 elements | 599.7 | 317.5 | 1.89× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 613.3 | 324.5 | 1.89× faster |
| sin | 3 elements | 360.7 | 190.8 | 1.89× faster |
| Array method: all | 1,024 elements | 1,635.7 | 864.7 | 1.89× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 39,123.7 | 20,647.9 | 1.89× faster |
| log | 3 elements | 427.0 | 225.3 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 302.3 | 159.5 | 1.90× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 616.8 | 325.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 566.3 | 298.0 | 1.90× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,236.4 | 6,438.1 | 1.90× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 719.0 | 377.8 | 1.90× faster |
| cos | 3 elements | 359.9 | 188.9 | 1.91× faster |
| tan | 3 elements | 366.2 | 192.1 | 1.91× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 1,640.1 | 860.0 | 1.91× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 548.3 | 286.8 | 1.91× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 621.0 | 324.8 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,234.0 | 645.3 | 1.91× faster |
| power | 3 elements | 424.9 | 222.1 | 1.91× faster |
| Array method: astype | 3 elements | 388.7 | 203.1 | 1.91× faster |
| log10 | 3 elements | 457.0 | 238.5 | 1.92× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 545.3 | 284.5 | 1.92× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.5 | 653.9 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,260.2 | 657.0 | 1.92× faster |
| greater equal | 1,024 elements | 607.0 | 316.3 | 1.92× faster |
| log1p | 3 elements | 459.0 | 239.0 | 1.92× faster |
| bitwise invert | 3 elements | 347.2 | 180.4 | 1.92× faster |
| Array method: max | 1,024 elements | 951.2 | 493.7 | 1.93× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 572.3 | 297.0 | 1.93× faster |
| pow | 3 elements | 429.2 | 222.6 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,225.8 | 634.4 | 1.93× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 72,242.6 | 37,387.6 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.7 | 639.9 | 1.93× faster |
| Column-major output: less | 16 × 8, float64, transposed | 639.0 | 330.3 | 1.93× faster |
| greater | 1,024 elements | 597.5 | 308.6 | 1.94× faster |
| bitwise not | 3 elements | 351.6 | 181.3 | 1.94× faster |
| not equal | 1,024 elements | 644.9 | 332.5 | 1.94× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,610.0 | 830.0 | 1.94× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,842.8 | 1,464.0 | 1.94× faster |
| isscalar | 3 elements | 841.5 | 433.0 | 1.94× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 934.8 | 480.5 | 1.95× faster |
| Arguments: tobytes order | 8 × 3, float64 | 435.5 | 223.5 | 1.95× faster |
| where | 1,024 elements | 1,778.4 | 912.2 | 1.95× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,262.9 | 646.9 | 1.95× faster |
| isinf | 1,024 elements | 656.8 | 336.3 | 1.95× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 585.0 | 299.5 | 1.95× faster |
| invert | 3 elements | 351.9 | 180.1 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,262.5 | 646.1 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,953.3 | 1,509.0 | 1.96× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 606.8 | 309.0 | 1.96× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,088.3 | 3,093.1 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,538.7 | 781.7 | 1.97× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 8,957.1 | 4,550.1 | 1.97× faster |
| signbit | 1,024 elements | 595.8 | 302.3 | 1.97× faster |
| integer operator.absolute | 1,024 elements, int64 | 716.8 | 363.6 | 1.97× faster |
| exp | 3 elements | 436.0 | 221.0 | 1.97× faster |
| floor divide | 1,024 elements | 8,286.2 | 4,196.8 | 1.97× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 552.0 | 279.5 | 1.97× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 360.5 | 182.5 | 1.98× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 893.0 | 452.0 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 560.3 | 283.5 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.7 | 650.8 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 395.1 | 199.8 | 1.98× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 947.3 | 478.9 | 1.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,183.2 | 598.1 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 536.3 | 271.0 | 1.98× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 433,454.4 | 218,708.9 | 1.98× faster |
| hypot | 3 elements | 407.0 | 205.2 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 978.0 | 493.0 | 1.98× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 715.3 | 360.0 | 1.99× faster |
| integer operator.power | 3 elements, int64 | 477.2 | 240.0 | 1.99× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,543.3 | 7,800.6 | 1.99× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 980.0 | 491.5 | 1.99× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,588.7 | 1,799.6 | 1.99× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,811.4 | 907.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 37,911.1 | 18,958.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 583.0 | 291.5 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 563.0 | 281.3 | 2.00× faster |
| 2D vector component-wise division | pre-existing rows | 393.8 | 196.7 | 2.00× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 21,063.8 | 10,504.4 | 2.01× faster |
| arcsin | 3 elements | 462.8 | 230.3 | 2.01× faster |
| operator.divmod | 3 elements | 1,032.4 | 513.4 | 2.01× faster |
| Arguments: bincount weights | 8 elements | 588.8 | 292.5 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 367.8 | 182.3 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,288.7 | 636.7 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,171.9 | 2,058.2 | 2.03× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 645.8 | 318.5 | 2.03× faster |
| Output reuse: signbit | 512 × 3, float64 | 577.8 | 284.3 | 2.03× faster |
| Array method: flatten | 1,024 elements | 505.8 | 248.8 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,158.3 | 1,550.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 1,025.1 | 503.0 | 2.04× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 562.5 | 276.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 814.3 | 399.3 | 2.04× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 730.8 | 358.3 | 2.04× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 631.5 | 309.5 | 2.04× faster |
| empty like | 1,024 elements | 360.8 | 176.8 | 2.04× faster |
| logical and | 3 elements | 391.5 | 191.7 | 2.04× faster |
| integer divmod | 3 elements, int64 | 987.9 | 482.5 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 808.8 | 395.0 | 2.05× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,004.5 | 490.5 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,296.9 | 632.8 | 2.05× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 595.5 | 290.5 | 2.05× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,140.6 | 18,090.9 | 2.05× faster |
| multiply | 1,024 elements | 800.6 | 389.4 | 2.06× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,078.0 | 18,032.9 | 2.06× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 698.3 | 339.5 | 2.06× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,436.3 | 697.8 | 2.06× faster |
| array | 3 elements | 351.3 | 170.5 | 2.06× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 606.8 | 294.0 | 2.06× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 652.0 | 315.8 | 2.06× faster |
| Arguments: astype dtype | 8 × 3, float64 | 388.3 | 188.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,242.2 | 1,567.2 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 429.5 | 207.0 | 2.07× faster |
| Array method: copy | 1,024 elements | 511.6 | 246.5 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,139.1 | 548.8 | 2.08× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,499.4 | 12,761.7 | 2.08× faster |
| Array method: min | 1,024 elements | 960.1 | 461.7 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 601.3 | 288.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,807.9 | 1,826.6 | 2.08× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,100.8 | 526.6 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,099.9 | 2.09× faster |
| size | 3 elements | 304.8 | 145.5 | 2.09× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 663.8 | 316.5 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 944.9 | 450.0 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 822.3 | 390.8 | 2.10× faster |
| sqrt out | 8 elements | 400.0 | 190.0 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 603.5 | 286.3 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 597.5 | 283.3 | 2.11× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 577.0 | 273.5 | 2.11× faster |
| Output reuse: isinf | 512 × 3, float64 | 620.3 | 293.8 | 2.11× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 113,580.5 | 53,754.1 | 2.11× faster |
| count nonzero | 16,384 values, packed bool | 1,108.0 | 524.0 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,193.8 | 564.1 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,594.5 | 751.5 | 2.12× faster |
| floor | 3 elements | 390.7 | 184.1 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 609.4 | 286.7 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,588.8 | 747.0 | 2.13× faster |
| integer less | 1,024 elements, int64 | 754.6 | 354.7 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 660.0 | 310.0 | 2.13× faster |
| ceil | 3 elements | 411.4 | 192.7 | 2.13× faster |
| column stack | 1,024 elements | 2,931.8 | 1,372.0 | 2.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,162.0 | 542.5 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,054.3 | 1,424.6 | 2.14× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 96,186.7 | 44,841.2 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 660.8 | 308.0 | 2.15× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 114,873.3 | 53,542.1 | 2.15× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 756.3 | 352.3 | 2.15× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,407.4 | 4,380.1 | 2.15× faster |
| integer greater | 1,024 elements, int64 | 726.6 | 337.7 | 2.15× faster |
| integer less equal | 1,024 elements, int64 | 724.0 | 336.4 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 854.0 | 396.5 | 2.15× faster |
| Output reuse: greater equal | 512 × 3, float64 | 796.3 | 369.5 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 845.7 | 392.4 | 2.16× faster |
| Output reuse: radians | 8 × 3, float64 | 345.5 | 160.3 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,503.9 | 1,161.7 | 2.16× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 698.0 | 323.8 | 2.16× faster |
| squared length | 16,384 values, packed bool | 1,094.3 | 507.5 | 2.16× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,339.8 | 10,354.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 818.0 | 379.0 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,330.1 | 615.6 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,148.8 | 531.6 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,880.5 | 1,795.3 | 2.16× faster |
| trunc | 1,024 elements | 741.0 | 341.8 | 2.17× faster |
| integer operator.remainder | 3 elements, int64 | 490.4 | 226.1 | 2.17× faster |
| isfinite | 3 elements | 411.8 | 189.8 | 2.17× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 583.8 | 269.0 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 954.0 | 439.5 | 2.17× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 453.5 | 208.8 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 602.4 | 277.3 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,055.5 | 485.6 | 2.17× faster |
| integer greater equal | 1,024 elements, int64 | 733.9 | 337.4 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,773.5 | 1,275.0 | 2.18× faster |
| fmax | 1,024 elements | 897.5 | 412.3 | 2.18× faster |
| integer abs | 3 elements, int64 | 369.7 | 169.7 | 2.18× faster |
| sign | 3 elements | 362.0 | 166.1 | 2.18× faster |
| frombuffer | 3 elements | 350.0 | 160.5 | 2.18× faster |
| logical xor | 3 elements | 387.9 | 177.8 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 866.8 | 396.5 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,134.4 | 1,432.4 | 2.19× faster |
| integer negative | 3 elements, int64 | 393.3 | 179.7 | 2.19× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 447.8 | 204.3 | 2.19× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,637.3 | 14,876.2 | 2.19× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 19,034.3 | 8,669.6 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,974.3 | 1,354.7 | 2.20× faster |
| integer absolute | 3 elements, int64 | 373.4 | 170.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 368.7 | 166.8 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,570.0 | 710.0 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 701.5 | 317.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,400.0 | 5,599.9 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,844.2 | 1,282.8 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,575.0 | 1,160.1 | 2.22× faster |
| minimum | 3 elements | 399.9 | 180.0 | 2.22× faster |
| atleast 2d | 1,024 elements | 603.3 | 271.5 | 2.22× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 900.0 | 2.22× faster |
| signbit | 3 elements | 407.0 | 183.0 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,121.5 | 503.9 | 2.23× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,454.6 | 3,796.8 | 2.23× faster |
| Output reuse: trunc | 512 × 3, float64 | 733.5 | 329.3 | 2.23× faster |
| fmin | 1,024 elements | 895.0 | 401.8 | 2.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,395.1 | 2,420.1 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,302.8 | 583.2 | 2.23× faster |
| true divide | 3 elements | 374.1 | 167.1 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,550.5 | 5,600.5 | 2.24× faster |
| bitwise not | 1,024 elements | 618.6 | 275.9 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,060.2 | 472.7 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 560.3 | 249.8 | 2.24× faster |
| rint | 3 elements | 455.8 | 203.2 | 2.24× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,849.8 | 14,637.7 | 2.24× faster |
| isinf | 3 elements | 411.0 | 183.0 | 2.25× faster |
| Arguments: fromiter count | 8 Python integers | 913.3 | 406.3 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,080.1 | 480.5 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.3 | 546.9 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,136.0 | 1,836.7 | 2.25× faster |
| sqrt | 3 elements | 348.8 | 154.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,229.7 | 544.9 | 2.26× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,240.6 | 549.2 | 2.26× faster |
| integer minimum | 3 elements, int64 | 412.3 | 182.5 | 2.26× faster |
| bitwise and | 1,024 elements | 709.2 | 313.7 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 404.6 | 178.9 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,990.3 | 1,761.4 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,255.5 | 553.9 | 2.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,071.5 | 472.7 | 2.27× faster |
| integer minimum | 1,024 elements, int64 | 766.5 | 338.0 | 2.27× faster |
| bitwise invert | 1,024 elements | 586.0 | 258.3 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.8 | 548.1 | 2.27× faster |
| divide | 3 elements | 376.6 | 165.7 | 2.27× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 955.5 | 420.3 | 2.27× faster |
| positive | 3 elements | 381.3 | 167.7 | 2.27× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,582.8 | 696.0 | 2.27× faster |
| invert | 1,024 elements | 578.1 | 254.2 | 2.27× faster |
| isnan | 3 elements | 436.3 | 191.8 | 2.27× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 19,893.6 | 8,739.4 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 926.3 | 406.5 | 2.28× faster |
| Output reuse: isfinite | 512 × 3, float64 | 657.5 | 288.3 | 2.28× faster |
| add | 1,024 elements | 785.9 | 344.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,127.3 | 494.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 928.0 | 406.5 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 800.0 | 350.0 | 2.29× faster |
| integer equal | 1,024 elements, int64 | 667.9 | 292.1 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,201.6 | 525.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,254.7 | 1,857.8 | 2.29× faster |
| ndim | 3 elements | 265.0 | 115.5 | 2.29× faster |
| logical or | 3 elements | 383.9 | 167.3 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,098.1 | 478.1 | 2.30× faster |
| operator.floordiv | 3 elements | 496.1 | 215.9 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,061.0 | 1,767.2 | 2.30× faster |
| fmin.different | 1,024 elements | 825.8 | 359.0 | 2.30× faster |
| logical not | 3 elements | 358.7 | 155.9 | 2.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,855.1 | 2,110.1 | 2.30× faster |
| integer maximum | 1,024 elements, int64 | 781.4 | 339.5 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,436.8 | 1,926.6 | 2.30× faster |
| ndim | 1,024 elements | 266.0 | 115.5 | 2.30× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 6,573.7 | 2,853.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,275.4 | 553.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 889.5 | 385.8 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,124.2 | 487.5 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,215.3 | 526.6 | 2.31× faster |
| atleast 2d | 3 elements | 622.0 | 269.5 | 2.31× faster |
| floor divide | 3 elements | 401.0 | 173.6 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,200.1 | 9,600.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,168.0 | 1,802.0 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,107.4 | 478.5 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,879.0 | 1,242.6 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 895.5 | 386.5 | 2.32× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 722.3 | 311.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,150.5 | 9,550.5 | 2.32× faster |
| integer operator.greater | 1,024 elements, int64 | 774.6 | 333.9 | 2.32× faster |
| rint | 1,024 elements | 833.0 | 359.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 416.4 | 179.4 | 2.32× faster |
| cumprod | 1,024 elements | 5,525.9 | 2,380.4 | 2.32× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,608.7 | 5,855.6 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 894.3 | 384.5 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 357.9 | 153.8 | 2.33× faster |
| integer operator.less equal | 1,024 elements, int64 | 775.2 | 333.1 | 2.33× faster |
| atleast 1d | 3 elements | 347.3 | 149.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,125.8 | 482.8 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,158.6 | 496.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,136.0 | 486.7 | 2.33× faster |
| maximum | 1,024 elements | 730.9 | 313.0 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,097.3 | 469.5 | 2.34× faster |
| trunc | 3 elements | 432.5 | 185.0 | 2.34× faster |
| abs | 3 elements | 360.5 | 154.0 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 954.3 | 407.4 | 2.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 779.5 | 332.7 | 2.34× faster |
| atleast 1d | 1,024 elements | 349.3 | 149.0 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 353.0 | 150.5 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,111.3 | 473.4 | 2.35× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,171.1 | 2,201.3 | 2.35× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,585.0 | 1,100.0 | 2.35× faster |
| integer not equal | 1,024 elements, int64 | 689.1 | 293.0 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,136.0 | 482.8 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,131.3 | 480.5 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,174.2 | 498.4 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.2 | 549.2 | 2.36× faster |
| Output reuse: multiply | 8 × 3, float64 | 566.8 | 240.3 | 2.36× faster |
| integer operator.less | 1,024 elements, int64 | 790.9 | 334.5 | 2.36× faster |
| copysign | 3 elements | 461.5 | 195.0 | 2.37× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,294.0 | 545.8 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.8 | 528.1 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.5 | 475.8 | 2.38× faster |
| size | 1,024 elements | 348.8 | 146.8 | 2.38× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,380.3 | 1,843.3 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 562.3 | 236.3 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,309.8 | 550.0 | 2.38× faster |
| absolute | 3 elements | 360.1 | 151.0 | 2.38× faster |
| Output reuse: add | 8 × 3, float64 | 596.3 | 249.8 | 2.39× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,053.2 | 4,629.8 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 672.3 | 281.5 | 2.39× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 428.8 | 179.5 | 2.39× faster |
| isnan | 1,024 elements | 650.3 | 272.0 | 2.39× faster |
| fabs | 3 elements | 414.0 | 173.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,097.7 | 458.6 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 882.0 | 368.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,349.9 | 8,900.1 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.3 | 464.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 880.8 | 367.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,600.0 | 9,000.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,151.6 | 1,729.3 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,250.5 | 12,600.0 | 2.40× faster |
| matmul | 1,024 elements | 905.2 | 377.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,988.4 | 2,075.8 | 2.40× faster |
| integer pow | 3 elements, int64 | 403.6 | 167.9 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,180.9 | 490.6 | 2.41× faster |
| maximum | 3 elements | 420.4 | 174.5 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,278.1 | 530.5 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,163.7 | 482.8 | 2.41× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,042.5 | 432.5 | 2.41× faster |
| integer power | 3 elements, int64 | 405.3 | 167.9 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,221.1 | 505.5 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.3 | 525.8 | 2.42× faster |
| result type | 1,024 elements | 256.9 | 105.8 | 2.43× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,414.8 | 582.3 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.5 | 471.1 | 2.43× faster |
| negative | 3 elements | 404.4 | 165.9 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,188.7 | 486.7 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.4 | 460.2 | 2.45× faster |
| result type | 3 elements | 260.0 | 106.3 | 2.45× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,683.6 | 9,266.9 | 2.45× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,805.7 | 9,310.8 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,265.6 | 516.4 | 2.45× faster |
| reshape | 1,024 elements | 868.5 | 354.3 | 2.45× faster |
| 2D vector unary plus | pre-existing rows | 369.8 | 150.8 | 2.45× faster |
| mod | 3 elements | 401.0 | 163.5 | 2.45× faster |
| fromiter | 3 elements | 793.5 | 323.5 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,109.0 | 452.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,882.5 | 1,989.5 | 2.45× faster |
| minimum | 1,024 elements | 734.2 | 299.0 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,151.6 | 468.0 | 2.46× faster |
| bitwise and | 3 elements | 379.7 | 153.9 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,786.0 | 1,936.8 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,650.5 | 12,400.0 | 2.47× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,030.3 | 3,247.2 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,652.8 | 1,880.9 | 2.47× faster |
| logical and | 1,024 elements | 1,559.9 | 630.4 | 2.47× faster |
| 3D vector unary plus | pre-existing rows | 374.7 | 151.4 | 2.47× faster |
| fmax | 3 elements | 505.8 | 204.3 | 2.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,737.2 | 1,105.5 | 2.48× faster |
| fmin | 3 elements | 491.5 | 198.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,550.5 | 9,100.5 | 2.48× faster |
| integer operator.invert | 3 elements, int64 | 429.3 | 173.2 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,207.4 | 487.1 | 2.48× faster |
| remainder | 3 elements | 407.0 | 164.0 | 2.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,301.6 | 524.2 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,599.7 | 1,852.4 | 2.48× faster |
| integer equal | 3 elements, int64 | 404.4 | 162.8 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,770.8 | 1,918.8 | 2.49× faster |
| bitwise or | 3 elements | 402.2 | 161.5 | 2.49× faster |
| Arguments: interp period | 512 elements | 19,455.3 | 7,800.1 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,200.5 | 8,900.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,354.7 | 543.0 | 2.49× faster |
| integer greater | 3 elements, int64 | 404.3 | 162.0 | 2.50× faster |
| integer less equal | 3 elements, int64 | 403.6 | 161.6 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 800.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 648.8 | 259.4 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,220.7 | 487.5 | 2.50× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 9,618.3 | 3,840.9 | 2.50× faster |
| integer add | 3 elements, int64 | 400.4 | 159.6 | 2.51× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 781.0 | 311.3 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,900.0 | 12,300.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,400.5 | 11,700.1 | 2.51× faster |
| around.decimals | 3 elements | 3,012.5 | 1,198.8 | 2.51× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 794.2 | 316.0 | 2.51× faster |
| Output reuse: not equal | 512 × 3, float64 | 762.0 | 302.8 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,605.1 | 1,826.2 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,260.6 | 2,086.0 | 2.52× faster |
| integer not equal | 3 elements, int64 | 431.9 | 171.2 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,184.8 | 469.5 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,156.7 | 1,641.4 | 2.53× faster |
| bincount | 3 elements | 474.0 | 187.0 | 2.53× faster |
| Output reuse: greater | 512 × 3, float64 | 1,429.3 | 563.8 | 2.54× faster |
| equal | 3 elements | 393.6 | 155.2 | 2.54× faster |
| right shift | 3 elements | 380.4 | 149.9 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,288.7 | 1,689.9 | 2.54× faster |
| not equal | 3 elements | 419.8 | 165.4 | 2.54× faster |
| Output reuse: square | 512 × 3, float64 | 681.8 | 268.5 | 2.54× faster |
| integer less | 3 elements, int64 | 414.2 | 163.1 | 2.54× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,386.6 | 8,814.8 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,804.4 | 1,891.4 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,686.0 | 1,843.4 | 2.54× faster |
| squared distance | 1,024 elements | 1,695.8 | 667.1 | 2.54× faster |
| integer operator.equal | 1,024 elements, int64 | 730.4 | 287.3 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,150.0 | 9,100.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,650.5 | 8,900.1 | 2.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 376.3 | 147.8 | 2.55× faster |
| integer operator.multiply | 1,024 elements, int64 | 974.2 | 382.6 | 2.55× faster |
| less | 3 elements | 392.6 | 154.0 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,847.7 | 1,508.6 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,592.3 | 1,800.4 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,022.3 | 792.8 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,071.1 | 1,203.5 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.6 | 474.2 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,571.9 | 1,787.5 | 2.56× faster |
| frombuffer | 1,024 elements | 392.3 | 153.3 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,028.8 | 791.0 | 2.56× faster |
| Arguments: bincount weights | 512 elements | 1,180.0 | 460.0 | 2.57× faster |
| integer subtract | 3 elements, int64 | 403.7 | 157.2 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,600.0 | 8,400.1 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,500.5 | 11,450.4 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,492.2 | 1,355.1 | 2.58× faster |
| arange | 3 elements | 452.6 | 175.5 | 2.58× faster |
| shape | 1,024 elements | 285.0 | 110.5 | 2.58× faster |
| bitwise xor | 3 elements | 390.9 | 151.3 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 450.5 | 174.3 | 2.58× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 421.5 | 163.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,000.5 | 11,600.1 | 2.59× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,424.3 | 937.3 | 2.59× faster |
| Output reuse: equal | 512 × 3, float64 | 779.5 | 301.3 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 974.6 | 376.6 | 2.59× faster |
| bitwise xor | 1,024 elements | 704.5 | 272.2 | 2.59× faster |
| shape | 3 elements | 286.8 | 110.8 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,300.5 | 9,000.0 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 655.5 | 253.1 | 2.59× faster |
| integer multiply | 3 elements, int64 | 406.0 | 156.7 | 2.59× faster |
| Output reuse: less | 512 × 3, float64 | 794.5 | 306.5 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,000.0 | 8,099.9 | 2.59× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 812.9 | 313.4 | 2.59× faster |
| sign | 1,024 elements | 1,175.4 | 452.1 | 2.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,308.7 | 1,657.1 | 2.60× faster |
| integer operator.invert | 1,024 elements, int64 | 648.6 | 249.4 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,433.2 | 550.8 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,893.0 | 1,495.3 | 2.60× faster |
| left shift | 1,024 elements | 742.3 | 285.1 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,212.1 | 464.9 | 2.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,650.5 | 1,400.0 | 2.61× faster |
| integer operator.positive | 3 elements, int64 | 424.6 | 162.8 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,272.3 | 487.5 | 2.61× faster |
| flip | 1,024 elements | 519.5 | 199.0 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,991.8 | 1,145.3 | 2.61× faster |
| integer operator.not equal | 1,024 elements, int64 | 757.9 | 290.0 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.9 | 413.3 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,358.3 | 1,665.3 | 2.62× faster |
| unravel index | 3 elements | 985.5 | 376.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,745.8 | 1,812.9 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 969.5 | 370.3 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,533.6 | 585.2 | 2.62× faster |
| greater | 3 elements | 408.7 | 155.7 | 2.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 600.3 | 228.5 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,650.5 | 9,000.1 | 2.63× faster |
| flip | 3 elements | 525.3 | 199.5 | 2.63× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,839.2 | 2,217.5 | 2.63× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 12,614.9 | 4,788.8 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,751.0 | 10,900.1 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,816.5 | 1,825.0 | 2.64× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 12,772.7 | 4,838.2 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 428.7 | 162.3 | 2.64× faster |
| left shift | 3 elements | 391.7 | 148.2 | 2.64× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 817.8 | 309.3 | 2.64× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 697.0 | 263.5 | 2.65× faster |
| Output reuse: sign | 512 × 3, float64 | 1,496.0 | 565.5 | 2.65× faster |
| column stack | 3 elements | 1,903.5 | 719.0 | 2.65× faster |
| squeeze | 1 × 3 | 343.0 | 129.5 | 2.65× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 20,840.7 | 7,864.0 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,201.2 | 453.1 | 2.65× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 12,745.0 | 4,802.5 | 2.65× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 12,836.5 | 4,834.2 | 2.66× faster |
| square | 1,024 elements | 733.8 | 276.3 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,176.6 | 443.0 | 2.66× faster |
| round.decimals | 3 elements | 3,113.0 | 1,172.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,550.0 | 11,500.0 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,600.0 | 8,500.5 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,216.0 | 457.0 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,404.7 | 527.7 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 953.5 | 357.8 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.9 | 407.8 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,232.8 | 461.3 | 2.67× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 705.8 | 264.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,177.0 | 440.2 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,527.4 | 1,318.0 | 2.68× faster |
| Output reuse: sign | 8 × 3, float64 | 354.8 | 132.5 | 2.68× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,346.1 | 13,935.8 | 2.68× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,577.1 | 3,200.3 | 2.68× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 926.8 | 345.5 | 2.68× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 957.8 | 357.0 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,000.5 | 8,199.9 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 666.0 | 247.7 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 986.7 | 366.8 | 2.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,903.7 | 5,538.8 | 2.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,124.0 | 417.5 | 2.69× faster |
| transpose | 16 × 64 | 504.8 | 187.5 | 2.69× faster |
| normalize | 1,024 elements | 3,098.0 | 1,150.5 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,192.2 | 442.6 | 2.69× faster |
| dot | 1,024 elements | 717.4 | 266.3 | 2.69× faster |
| copysign | 1,024 elements | 1,435.5 | 532.5 | 2.70× faster |
| Output reuse: less equal | 512 × 3, float64 | 834.0 | 309.3 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.6 | 404.7 | 2.70× faster |
| 2D vector negation | pre-existing rows | 402.3 | 149.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.0 | 1,705.1 | 2.70× faster |
| 3D vector negation | pre-existing rows | 401.6 | 148.7 | 2.70× faster |
| Array protocol: unpickle | 3 int64 elements | 4,756.5 | 1,758.9 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 959.4 | 354.7 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,910.6 | 1,444.9 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 987.5 | 364.5 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,107.0 | 408.6 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 955.1 | 352.4 | 2.71× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,375.5 | 507.5 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,081.3 | 398.8 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,132.9 | 1,154.7 | 2.71× faster |
| integer true divide | 3 elements, int64 | 935.3 | 344.6 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,910.2 | 1,440.6 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,052.7 | 387.5 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,863.9 | 5,835.3 | 2.72× faster |
| less equal | 3 elements | 421.3 | 154.9 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 973.5 | 357.8 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 963.3 | 353.9 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 970.7 | 356.3 | 2.72× faster |
| arange | 1,024 elements | 737.3 | 270.2 | 2.73× faster |
| searchsorted | 1,024 elements | 14,767.5 | 5,410.1 | 2.73× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,831.9 | 5,430.6 | 2.73× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 68,241.8 | 24,968.6 | 2.73× faster |
| greater equal | 3 elements | 423.5 | 154.9 | 2.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 757.8 | 277.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.5 | 3,600.0 | 2.74× faster |
| Output reuse: sqrt | 8 × 3, float64 | 362.3 | 132.3 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,196.5 | 436.7 | 2.74× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 938.0 | 342.3 | 2.74× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,612.7 | 3,140.0 | 2.74× faster |
| integer divide | 3 elements, int64 | 936.8 | 341.5 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 973.1 | 354.7 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,026.6 | 374.2 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 969.5 | 353.1 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.6 | 394.5 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,219.2 | 443.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,350.0 | 10,300.5 | 2.75× faster |
| nonzero | 3 elements | 655.3 | 238.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,095.3 | 397.7 | 2.75× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,005.3 | 365.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,100.0 | 10,200.1 | 2.75× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,541.5 | 3,100.0 | 2.76× faster |
| Output reuse: rint | 8 × 3, float64 | 327.8 | 118.8 | 2.76× faster |
| Array protocol: pickle | 3 int64 elements | 7,351.9 | 2,663.1 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,366.0 | 494.5 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,264.9 | 457.8 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 15,697.5 | 5,679.0 | 2.76× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,387.9 | 3,396.3 | 2.76× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,717.8 | 3,151.8 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 962.9 | 348.1 | 2.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,577.0 | 1,287.1 | 2.78× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,997.6 | 1,798.0 | 2.78× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,518.6 | 3,064.5 | 2.78× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,709.1 | 3,133.0 | 2.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,700.0 | 970.0 | 2.78× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,566.1 | 3,075.5 | 2.79× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,251.3 | 1,167.3 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,200.0 | 7,599.9 | 2.79× faster |
| Output reuse: add | 1,024 elements, packed float64 | 850.3 | 304.8 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,350.5 | 9,800.0 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 944.2 | 338.3 | 2.79× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,743.2 | 3,132.1 | 2.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 953.0 | 341.3 | 2.79× faster |
| right shift | 1,024 elements | 836.3 | 299.4 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,101.0 | 2,900.0 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 943.0 | 337.5 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,501.0 | 10,200.0 | 2.79× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,570.0 | 3,065.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 963.3 | 344.5 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,980.1 | 1,422.7 | 2.80× faster |
| isclose | 128 × 128, strided float64, broadcast column | 73,688.6 | 26,323.2 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 499.9 | 2.80× faster |
| diag | 3 elements | 1,133.3 | 404.5 | 2.80× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,034.5 | 368.8 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,404.4 | 1,569.9 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,425.1 | 1,932.8 | 2.81× faster |
| Output reuse: invert | 512 × 3, int64 | 672.3 | 239.3 | 2.81× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,747.9 | 3,111.4 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 965.6 | 343.4 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 791.0 | 281.3 | 2.81× faster |
| transpose | 1 × 3 | 516.0 | 183.5 | 2.81× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,120.2 | 13,197.8 | 2.81× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,721.0 | 611.5 | 2.81× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 36,980.9 | 13,138.2 | 2.81× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,744.1 | 2,040.3 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,259.8 | 447.3 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,549.2 | 549.6 | 2.82× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,699.1 | 3,085.2 | 2.82× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,662.7 | 3,070.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.0 | 427.4 | 2.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 325.8 | 115.3 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 973.5 | 343.7 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| bool | scalar 3 | 333.8 | 117.8 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,019.2 | 1,065.2 | 2.83× faster |
| fmin.different | 3 elements | 436.0 | 153.8 | 2.83× faster |
| Output reuse: clip | 512 × 3, float64 | 3,634.6 | 1,281.3 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.2 | 435.2 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.7 | 382.8 | 2.84× faster |
| sort | 64 × 64, bool, strided axis 0 | 19,452.0 | 6,851.9 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,228.9 | 432.8 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,704.0 | 1,303.1 | 2.84× faster |
| bool | scalar 1,024 | 335.5 | 118.0 | 2.84× faster |
| integer operator.bitwise or | 3 elements, int64 | 473.0 | 166.3 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 796.5 | 279.7 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.7 | 1,441.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,800.5 | 8,001.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,227.4 | 430.5 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 719.5 | 252.3 | 2.85× faster |
| integer positive | 1,024 elements, int64 | 676.5 | 237.0 | 2.85× faster |
| Output reuse: invert | 8 × 3, int64 | 316.0 | 110.5 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 477.7 | 167.0 | 2.86× faster |
| logical xor | 1,024 elements | 1,704.9 | 595.9 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.9 | 456.3 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,119.6 | 1,438.7 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,145.0 | 1,447.3 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 465.5 | 162.5 | 2.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,925.2 | 5,554.0 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,265.3 | 1,834.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,990.7 | 1,388.7 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,477.0 | 1,557.8 | 2.87× faster |
| reshape | 3 elements | 887.5 | 308.8 | 2.87× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 20,747.6 | 7,217.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.1 | 2,400.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.1 | 2,400.0 | 2.88× faster |
| argmax | 1,024 elements | 1,751.8 | 609.3 | 2.88× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,764.3 | 613.5 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,018.6 | 1,742.5 | 2.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,172.7 | 407.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,037.3 | 1,747.8 | 2.88× faster |
| interp.unordered | 3 elements | 1,008.3 | 349.8 | 2.88× faster |
| fliplr | 3 elements | 458.5 | 159.0 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,077.4 | 373.4 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.4 | 381.3 | 2.89× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,384.3 | 479.5 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,122.3 | 388.7 | 2.89× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,097.8 | 379.3 | 2.89× faster |
| diag | 32 elements | 1,583.5 | 546.8 | 2.90× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 996.1 | 343.8 | 2.90× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,282.7 | 3,549.0 | 2.90× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,119.6 | 3,491.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.8 | 1,412.5 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,538.3 | 1,218.4 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,386.8 | 1,164.9 | 2.91× faster |
| allclose | 128 × 128, strided float64, broadcast column | 75,947.7 | 26,115.6 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.5 | 384.0 | 2.92× faster |
| logical not | 1,024 elements | 1,070.4 | 367.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.1 | 2,400.0 | 2.92× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 222,650.7 | 76,176.2 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,128.9 | 385.9 | 2.93× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 223,694.4 | 76,414.7 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,139.1 | 389.1 | 2.93× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.5 | 1,400.0 | 2.93× faster |
| interp | 3 elements | 896.5 | 306.0 | 2.93× faster |
| Output reuse: abs | 8 × 3, float64 | 333.0 | 113.5 | 2.93× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 9,071.2 | 3,088.9 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 15,085.8 | 5,135.2 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,375.4 | 468.0 | 2.94× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 19,300.9 | 6,563.6 | 2.94× faster |
| squared length | 1,024 elements | 759.5 | 258.2 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,950.5 | 9,500.0 | 2.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 354.3 | 120.3 | 2.95× faster |
| operator.matmul | 1,024 elements | 972.3 | 330.0 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,720.6 | 6,012.2 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,135.6 | 385.2 | 2.95× faster |
| diagonal | 32 × 32 | 850.8 | 288.5 | 2.95× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,628.2 | 14,443.2 | 2.95× faster |
| inner | 1,024 elements | 993.8 | 336.3 | 2.96× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,980.0 | 670.0 | 2.96× faster |
| Output reuse: isinf | 8 × 3, float64 | 339.3 | 114.8 | 2.96× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,298.3 | 1,454.3 | 2.96× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,654.4 | 1,573.9 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,800.4 | 9,400.0 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 993.8 | 335.9 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 995.3 | 336.3 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,186.4 | 1,414.5 | 2.96× faster |
| count nonzero | 3 elements | 384.8 | 130.0 | 2.96× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,221.6 | 2,439.5 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,145.4 | 1,062.5 | 2.96× faster |
| integer operator.not equal | 3 elements, int64 | 468.7 | 158.2 | 2.96× faster |
| vecdot | 1,024 elements | 834.8 | 281.5 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,503.2 | 1,180.9 | 2.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,417.3 | 1,486.7 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,800.0 | 9,350.0 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,480.9 | 1,170.7 | 2.97× faster |
| integer operator.less | 3 elements, int64 | 470.4 | 158.2 | 2.97× faster |
| integer operator.equal | 3 elements, int64 | 471.8 | 158.6 | 2.97× faster |
| integer operator.greater equal | 3 elements, int64 | 468.3 | 157.4 | 2.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,950.5 | 2,000.0 | 2.98× faster |
| diagonal | 1 × 3 | 864.5 | 290.3 | 2.98× faster |
| Array method: prod | 3 elements | 779.0 | 261.5 | 2.98× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.2 | 1,273.8 | 2.98× faster |
| operator.right shift | 1,024 elements | 939.4 | 315.0 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,132.8 | 379.7 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 5,700.0 | 1,910.0 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,550.0 | 3,200.0 | 2.98× faster |
| Arguments: take clip | 512 × 3, float64 | 2,895.1 | 970.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,600.0 | 8,900.0 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,253.1 | 419.1 | 2.99× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 6,895.7 | 2,304.0 | 2.99× faster |
| Output reuse: positive | 8 × 3, float64 | 351.3 | 117.3 | 2.99× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,270.3 | 1,425.5 | 3.00× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,481.1 | 1,495.8 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.1 | 2,400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,100.0 | 2,699.9 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,100.5 | 2,700.0 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 770.7 | 256.8 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 474.7 | 157.9 | 3.01× faster |
| fliplr | 1,024 elements | 450.5 | 149.8 | 3.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,536.2 | 4,833.3 | 3.01× faster |
| integer operator.greater | 3 elements, int64 | 473.1 | 157.2 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.5 | 436.7 | 3.01× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 705.3 | 234.3 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,134.0 | 376.6 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.6 | 434.4 | 3.01× faster |
| int64 | scalar 1,024 | 354.5 | 117.5 | 3.02× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 913.0 | 302.5 | 3.02× faster |
| copy | 3 elements | 538.3 | 178.3 | 3.02× faster |
| Output reuse: floor | 8 × 3, float64 | 363.3 | 120.3 | 3.02× faster |
| int64 | scalar 3 | 347.3 | 115.0 | 3.02× faster |
| integer operator.positive | 1,024 elements, int64 | 719.0 | 237.9 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,569.6 | 1,179.7 | 3.03× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,168.8 | 716.5 | 3.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,495.8 | 1,154.7 | 3.03× faster |
| integer operator.true divide | 3 elements, int64 | 1,005.2 | 332.0 | 3.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,232.4 | 407.0 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,169.2 | 385.9 | 3.03× faster |
| sort | 3 elements, non-monotonic | 1,066.5 | 351.5 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,836.0 | 1,593.4 | 3.04× faster |
| bitwise or | 1,024 elements | 793.5 | 261.4 | 3.04× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,204.0 | 396.0 | 3.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 15,479.1 | 5,090.7 | 3.04× faster |
| copy | 1,024 elements | 805.3 | 264.8 | 3.04× faster |
| eye | 2 × 2 | 1,286.5 | 422.8 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,175.0 | 385.9 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,080.1 | 354.7 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| interp | 1,024 elements | 6,308.1 | 2,068.3 | 3.05× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,450.1 | 3,425.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.5 | 1,700.0 | 3.06× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 741.5 | 242.3 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.5 | 363.3 | 3.06× faster |
| isclose | 128 × 128, strided int64, broadcast column | 76,023.7 | 24,812.1 | 3.06× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 5,563.3 | 1,813.0 | 3.07× faster |
| operator.right shift | 3 elements | 472.0 | 153.7 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,471.8 | 478.5 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,000.1 | 2,600.0 | 3.08× faster |
| frombuffer.offset | 3 elements | 679.5 | 220.5 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,982.9 | 967.6 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,224.9 | 3,962.6 | 3.09× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,729.1 | 1,206.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,230.1 | 720.0 | 3.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,630.3 | 1,171.5 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,605.9 | 1,484.4 | 3.10× faster |
| integer operator.subtract | 3 elements, int64 | 502.0 | 161.7 | 3.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 354.0 | 114.0 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,146.1 | 368.8 | 3.11× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,278.3 | 411.3 | 3.11× faster |
| Output reuse: ceil | 8 × 3, float64 | 375.3 | 120.5 | 3.11× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,990.0 | 1,600.0 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,427.0 | 1,097.7 | 3.12× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,951.7 | 5,107.8 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 689.3 | 220.7 | 3.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,246.6 | 1,679.8 | 3.12× faster |
| integer operator.add | 3 elements, int64 | 484.7 | 154.9 | 3.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.5 | 354.7 | 3.14× faster |
| operator.xor | 1,024 elements | 864.7 | 275.2 | 3.14× faster |
| operator.left shift | 3 elements | 477.1 | 151.5 | 3.15× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,097.2 | 9,238.9 | 3.15× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,167.8 | 687.5 | 3.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,070.8 | 1,289.5 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,304.0 | 1,046.1 | 3.16× faster |
| integer operator.multiply | 3 elements, int64 | 510.6 | 161.6 | 3.16× faster |
| operator.xor | 3 elements | 486.1 | 153.8 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,141.0 | 360.6 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,120.7 | 353.1 | 3.17× faster |
| Output reuse: fabs | 8 × 3, float64 | 352.5 | 111.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,399.9 | 1,700.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 781.3 | 245.0 | 3.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,273.9 | 1,025.8 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,157.4 | 362.5 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,225.8 | 1,323.5 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.5 | 3,100.0 | 3.19× faster |
| outer | 1,024 elements | 11,784.9 | 3,683.8 | 3.20× faster |
| Array method: min | 3 elements | 695.9 | 217.5 | 3.20× faster |
| vstack | 1,024 elements | 2,915.5 | 908.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,500.5 | 4,500.0 | 3.22× faster |
| random.rand | 3 elements | 728.3 | 226.0 | 3.22× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,228.1 | 380.5 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,300.5 | 3,500.0 | 3.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,230.0 | 690.0 | 3.23× faster |
| Output reuse: negative | 8 × 3, float64 | 388.0 | 119.8 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,854.7 | 1,189.9 | 3.24× faster |
| broadcast arrays | 1,024 elements | 1,514.0 | 467.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,700.0 | 3,300.0 | 3.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,114.1 | 1,268.8 | 3.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,110.1 | 650.0 | 3.25× faster |
| around.decimals | 1,024 elements | 4,631.3 | 1,426.0 | 3.25× faster |
| trace | 32 × 32 | 1,296.0 | 399.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,628.0 | 3,883.7 | 3.25× faster |
| operator.left shift | 1,024 elements | 876.4 | 269.5 | 3.25× faster |
| Array method: max | 3 elements | 709.1 | 217.9 | 3.25× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,940.0 | 902.3 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,300.0 | 5,000.6 | 3.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,850.5 | 2,100.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,297.3 | 1,010.6 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,000.0 | 4,900.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,001.0 | 4,900.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,268.0 | 1,305.9 | 3.27× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,496.1 | 1,068.8 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,200.5 | 4,950.0 | 3.27× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,781.3 | 542.8 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,100.0 | 4,600.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 12,892.4 | 3,923.2 | 3.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,509.4 | 1,067.6 | 3.29× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,241.5 | 377.5 | 3.29× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 58,082.6 | 17,645.5 | 3.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,917.2 | 1,189.1 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,500.0 | 4,400.0 | 3.30× faster |
| intp | scalar 1,024 | 378.0 | 114.5 | 3.30× faster |
| all | 1,024 elements | 2,592.3 | 784.3 | 3.31× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,049.0 | 3,947.4 | 3.31× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,332.3 | 3,426.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,860.2 | 1,166.4 | 3.31× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,019.1 | 1,516.3 | 3.31× faster |
| eye | 32 × 32 | 1,671.0 | 504.8 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.4 | 1,145.7 | 3.31× faster |
| broadcast arrays | 3 elements | 1,470.0 | 443.8 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,600.5 | 4,400.0 | 3.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,093.0 | 1,231.7 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,800.0 | 4,450.4 | 3.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| in-place power | 1,024 elements | 1,000.0 | 300.0 | 3.33× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,176.3 | 3,951.9 | 3.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,086.7 | 325.8 | 3.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,870.1 | 560.0 | 3.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,971.5 | 1,188.3 | 3.34× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,060.8 | 3,905.9 | 3.34× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,290.0 | 384.3 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,314.1 | 1,284.4 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,074.7 | 914.1 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.5 | 1,100.0 | 3.36× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 22,583.1 | 6,700.1 | 3.37× faster |
| ptp | 1,024 elements | 2,818.5 | 835.8 | 3.37× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,374.7 | 12,861.9 | 3.37× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,734.8 | 1,107.3 | 3.37× faster |
| round.decimals | 1,024 elements | 4,675.1 | 1,381.5 | 3.38× faster |
| intp | scalar 3 | 389.8 | 115.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,600.5 | 4,300.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,541.3 | 744.5 | 3.41× faster |
| divmod | 3 elements | 950.6 | 278.1 | 3.42× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,400.1 | 2,749.7 | 3.42× faster |
| isneginf | 1,024 elements | 2,035.3 | 592.3 | 3.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,024.7 | 1,461.4 | 3.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,019.6 | 1,165.3 | 3.45× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,915.0 | 555.0 | 3.45× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 748.3 | 216.8 | 3.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,093.4 | 1,185.6 | 3.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,782.5 | 1,094.2 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,350.5 | 4,150.5 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,911.0 | 1,419.2 | 3.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.6 | 137.5 | 3.47× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,118.8 | 322.7 | 3.47× faster |
| Array method: prod | 1,024 elements | 2,007.0 | 578.8 | 3.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 490.6 | 141.4 | 3.47× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,570.0 | 740.1 | 3.47× faster |
| matmul | 3 elements | 796.3 | 229.3 | 3.47× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,945.0 | 560.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,550.0 | 3.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 476.6 | 135.9 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,200.5 | 4,900.0 | 3.51× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.1 | 640.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,200.9 | 4,600.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,800.0 | 4,200.0 | 3.52× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,788.7 | 1,074.2 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 730.5 | 207.0 | 3.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,102.3 | 2,858.9 | 3.53× faster |
| Array method: any | 3 elements | 1,436.3 | 406.3 | 3.54× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,295.4 | 6,301.3 | 3.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,035.2 | 857.8 | 3.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,561.0 | 1,004.3 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,250.5 | 4,300.0 | 3.55× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 934.0 | 263.3 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,400.0 | 4,900.0 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,650.5 | 4,400.5 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,650.5 | 4,399.9 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 998.5 | 280.5 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,451.0 | 4,900.0 | 3.56× faster |
| flatnonzero | 3 elements | 1,367.3 | 383.8 | 3.56× faster |
| full | 1,024 elements | 1,113.5 | 312.3 | 3.57× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 23,107.5 | 6,472.1 | 3.57× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 30,611.7 | 8,573.9 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.5 | 1,400.0 | 3.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 996.9 | 278.9 | 3.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,019.2 | 1,123.8 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,199.9 | 4,800.0 | 3.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,577.0 | 718.8 | 3.59× faster |
| ix  | 1,024 elements | 2,941.2 | 819.1 | 3.59× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 23,011.4 | 6,407.8 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,350.0 | 4,550.4 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,162.5 | 323.4 | 3.59× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 20,890.9 | 5,809.3 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 2,650.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,085.2 | 1,411.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,107.9 | 1,417.2 | 3.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 569.5 | 157.8 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,388.0 | 1,491.4 | 3.61× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,429.4 | 2,055.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,200.0 | 4,199.9 | 3.62× faster |
| Array method: sum | 1,024 elements | 1,003.0 | 277.0 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,700.1 | 1,850.0 | 3.62× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,258.0 | 5,040.6 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,171.9 | 323.1 | 3.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 16,000.0 | 4,400.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,893.4 | 1,069.2 | 3.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 599.0 | 164.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 16,578.8 | 4,536.4 | 3.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.9 | 346.9 | 3.66× faster |
| diff | 1,024 elements | 3,108.0 | 849.0 | 3.66× faster |
| rad2deg | 1,024 elements | 1,840.4 | 501.7 | 3.67× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 74,472.9 | 20,299.1 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,543.8 | 1,235.6 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 995.7 | 270.7 | 3.68× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,419.3 | 2,831.5 | 3.68× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,171.8 | 1,133.5 | 3.68× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 9,868.9 | 2,679.6 | 3.68× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,648.4 | 1,804.5 | 3.68× faster |
| Output reuse: fmax | 8 × 3, float64 | 611.3 | 165.8 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,901.0 | 1,600.0 | 3.69× faster |
| positive | 1,024 elements | 904.6 | 245.1 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,800.0 | 4,000.0 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,609.8 | 1,244.2 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,650.0 | 2,600.0 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,655.1 | 445.0 | 3.72× faster |
| degrees | 1,024 elements | 1,700.5 | 456.8 | 3.72× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,238.8 | 869.8 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 954.2 | 255.9 | 3.73× faster |
| array equiv | 1,024 elements | 2,530.8 | 678.0 | 3.73× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,112.2 | 2,706.5 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,200.0 | 3,800.0 | 3.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,479.6 | 4,409.1 | 3.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,162.1 | 310.9 | 3.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,133.6 | 303.1 | 3.74× faster |
| Arguments: searchsorted right | 512 elements | 1,310.0 | 350.0 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,749.9 | 1,800.0 | 3.75× faster |
| squared length | 128 values, packed bool | 311.3 | 83.0 | 3.75× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,330.1 | 1,420.0 | 3.75× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,276.1 | 2,735.5 | 3.76× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 765.0 | 203.5 | 3.76× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,370.5 | 364.5 | 3.76× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,897.6 | 1,302.5 | 3.76× faster |
| trace | 1 × 3 | 1,394.3 | 369.3 | 3.78× faster |
| distance | 1,024 elements | 2,934.2 | 775.4 | 3.78× faster |
| integer operator.power | 1,024 elements, int64 | 2,268.8 | 598.6 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,450.5 | 4,600.0 | 3.79× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,578.3 | 942.5 | 3.80× faster |
| logical or | 1,024 elements | 1,564.3 | 412.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,324.6 | 348.8 | 3.80× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 38,300.7 | 10,080.9 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,750.0 | 4,400.0 | 3.81× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,267.1 | 1,646.0 | 3.81× faster |
| array equiv | 3 elements | 1,892.3 | 496.8 | 3.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 970.7 | 254.7 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,522.0 | 1,448.5 | 3.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 530.5 | 139.1 | 3.81× faster |
| array equal | 1,024 elements | 2,162.8 | 567.0 | 3.81× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,105.0 | 289.5 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,801.1 | 4,400.0 | 3.82× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,461.2 | 2,736.6 | 3.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,499.9 | 1,700.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 938.8 | 245.2 | 3.83× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 47,646.7 | 12,435.9 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 955.1 | 249.1 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,650.0 | 4,600.0 | 3.84× faster |
| 2D vector addition | indexed row, tuple as right operand | 973.1 | 253.6 | 3.84× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,224.1 | 1,097.5 | 3.85× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,812.8 | 990.5 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,618.8 | 1,198.9 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,337.5 | 346.9 | 3.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,629.0 | 422.5 | 3.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,399.9 | 1,400.0 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 926.6 | 240.2 | 3.86× faster |
| ravel multi index | 3 elements | 1,165.0 | 301.8 | 3.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,171.3 | 821.3 | 3.86× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,276.0 | 330.3 | 3.86× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 202,151.1 | 52,324.8 | 3.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,600.0 | 3.88× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,614.1 | 1,704.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,600.5 | 1,700.0 | 3.88× faster |
| Arguments: fromiter count | 512 Python integers | 11,305.2 | 2,910.0 | 3.88× faster |
| cumsum | 1,024 elements | 4,247.3 | 1,092.5 | 3.89× faster |
| rollaxis | 1 × 3 | 820.0 | 210.3 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 960.8 | 246.4 | 3.90× faster |
| ix  | 3 elements | 2,957.7 | 758.5 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 951.1 | 243.9 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,142.6 | 293.0 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,966.9 | 1,016.4 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,314.9 | 1,361.0 | 3.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,250.5 | 1,600.0 | 3.91× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 58,491.6 | 14,958.5 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 964.8 | 246.6 | 3.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.3 | 278.1 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 981.8 | 250.6 | 3.92× faster |
| where | 3 elements | 869.5 | 221.9 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| diff | 3 elements | 2,447.8 | 623.8 | 3.92× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,048.3 | 266.5 | 3.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.5 | 1,500.0 | 3.93× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,709.5 | 4,247.7 | 3.93× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 59,155.7 | 15,027.0 | 3.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,054.5 | 267.8 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 978.5 | 248.4 | 3.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 523.4 | 132.8 | 3.94× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 201,356.1 | 51,071.8 | 3.94× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,576.8 | 8,769.1 | 3.94× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 964.9 | 244.5 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,156.7 | 293.0 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,003.0 | 253.5 | 3.96× faster |
| array equal | 3 elements | 1,634.0 | 412.5 | 3.96× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,068.0 | 269.3 | 3.97× faster |
| rollaxis | 16 × 64 | 830.3 | 209.3 | 3.97× faster |
| integer power | 1,024 elements, int64 | 2,067.2 | 521.0 | 3.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,500.0 | 3,400.0 | 3.97× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,501.0 | 3,400.0 | 3.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,809.5 | 1,462.5 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 984.4 | 247.7 | 3.97× faster |
| Arguments: take clip | 8 × 3, float64 | 1,419.3 | 356.5 | 3.98× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,577.1 | 1,902.8 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 989.6 | 248.2 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,688.4 | 1,175.4 | 3.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,150.5 | 6,299.9 | 3.99× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,595.1 | 900.0 | 3.99× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,335.5 | 334.0 | 4.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,000.5 | 6,250.5 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.5 | 1,600.0 | 4.00× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 4,166.3 | 1,041.3 | 4.00× faster |
| fromiter | 1,024 elements | 20,697.3 | 5,172.8 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.5 | 400.0 | 4.00× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,816.6 | 953.8 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 998.8 | 249.3 | 4.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,250.0 | 6,299.9 | 4.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,019.4 | 254.2 | 4.01× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,979.8 | 1,489.8 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,015.2 | 252.3 | 4.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,691.5 | 420.3 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,419.5 | 352.5 | 4.03× faster |
| full like | 1,024 elements | 1,373.3 | 341.0 | 4.03× faster |
| integer pow | 1,024 elements, int64 | 2,083.5 | 516.6 | 4.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,130.5 | 280.1 | 4.04× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,248.8 | 556.8 | 4.04× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,507.0 | 373.0 | 4.04× faster |
| vstack | 3 elements | 2,300.0 | 569.0 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 995.3 | 246.2 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,150.8 | 284.4 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 992.6 | 245.3 | 4.05× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,045.3 | 257.8 | 4.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,200.0 | 3,500.0 | 4.06× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,220.1 | 1,040.0 | 4.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 591.3 | 145.7 | 4.06× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,146.9 | 282.4 | 4.06× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,161.7 | 285.9 | 4.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 966.0 | 237.5 | 4.07× faster |
| nanmax | 1,024 elements, finite/NaN | 3,704.1 | 910.5 | 4.07× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 197,289.5 | 48,490.0 | 4.07× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,727.7 | 3,864.7 | 4.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,500.1 | 6,500.0 | 4.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,500.9 | 6,500.0 | 4.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,458.6 | 848.1 | 4.08× faster |
| argmin | 1,024 elements | 1,713.5 | 420.0 | 4.08× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,801.3 | 441.5 | 4.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,300.0 | 3,499.9 | 4.09× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 45,171.9 | 11,037.7 | 4.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 624.5 | 152.5 | 4.10× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 715.5 | 174.7 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,296.1 | 316.4 | 4.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,175.8 | 286.7 | 4.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,850.5 | 6,300.0 | 4.10× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 18,154.7 | 4,421.2 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,168.0 | 284.4 | 4.11× faster |
| hstack | 1,024 elements | 2,284.4 | 555.8 | 4.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,901.0 | 6,300.5 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 899.9 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,293.4 | 314.1 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,290.3 | 313.3 | 4.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,326.3 | 1,293.0 | 4.12× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,762.7 | 6,736.9 | 4.12× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,753.8 | 425.5 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,023.3 | 248.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,454.8 | 352.5 | 4.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 342.2 | 82.8 | 4.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,650.5 | 6,200.6 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 747.5 | 180.5 | 4.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,950.0 | 3,850.5 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,468.5 | 354.5 | 4.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 343.0 | 82.8 | 4.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,399.9 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.5 | 1,400.0 | 4.14× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 557.0 | 134.4 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,172.3 | 282.8 | 4.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,350.0 | 4.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 893.8 | 215.0 | 4.16× faster |
| isposinf | 1,024 elements | 2,511.8 | 604.0 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,120.3 | 268.0 | 4.18× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,599.9 | 4.19× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,185.2 | 282.8 | 4.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,333.7 | 1,030.5 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,450.0 | 4.21× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,768.1 | 893.8 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 17,596.0 | 4,171.5 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 17,373.7 | 4,110.2 | 4.23× faster |
| identity | 2 × 2 | 1,900.0 | 448.8 | 4.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 849.9 | 4.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,900.0 | 2,100.5 | 4.24× faster |
| vecdot | 3 elements | 751.5 | 177.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.8 | 282.8 | 4.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 752.0 | 176.9 | 4.25× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 75,034.7 | 17,638.8 | 4.25× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 204,979.9 | 48,101.0 | 4.26× faster |
| integer operator.matmul | 3 elements, int64 | 839.0 | 196.8 | 4.26× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 199,784.1 | 46,833.5 | 4.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| identity | 32 × 32 | 2,325.5 | 545.0 | 4.27× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,924.0 | 450.8 | 4.27× faster |
| nanmin | 1,024 elements, finite/NaN | 3,773.8 | 883.8 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,950.0 | 6,300.0 | 4.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,760.1 | 645.0 | 4.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,050.5 | 5,850.0 | 4.28× faster |
| ones | 1,024 elements | 1,264.7 | 295.3 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,701.0 | 6,000.0 | 4.28× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| 3D vector addition | existing row, tuple as right operand | 782.6 | 182.6 | 4.29× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,645.1 | 850.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 757.4 | 176.3 | 4.30× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 201,142.6 | 46,786.0 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,800.0 | 6,000.0 | 4.30× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,585.1 | 2,460.0 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,250.5 | 6,099.9 | 4.30× faster |
| full | 3 elements | 799.0 | 185.3 | 4.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,345.3 | 1,238.5 | 4.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,399.9 | 1,250.0 | 4.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,050.5 | 1,400.0 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,050.0 | 6,001.0 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 339.1 | 78.1 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,166.4 | 268.4 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 764.9 | 175.9 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,785.1 | 1,790.0 | 4.35× faster |
| Output reuse: not equal | 8 × 3, float64 | 575.8 | 132.3 | 4.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,000.1 | 6,200.0 | 4.35× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 748.8 | 171.9 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 780.0 | 179.0 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,200.5 | 6,000.0 | 4.37× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 468.8 | 107.3 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,499.9 | 800.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| repeat | 1,024 elements | 2,953.8 | 675.0 | 4.38× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,821.6 | 872.3 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,284.0 | 293.0 | 4.38× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,461.1 | 1,702.3 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,746.9 | 853.1 | 4.39× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,066.4 | 1,834.3 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,978.6 | 1,359.5 | 4.40× faster |
| Output reuse: less equal | 8 × 3, float64 | 579.8 | 131.8 | 4.40× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 90,436.1 | 20,556.8 | 4.40× faster |
| Output reuse: positive | 512 × 3, float64 | 1,011.0 | 229.8 | 4.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,800.0 | 2,000.0 | 4.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.1 | 1,500.0 | 4.40× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,861.7 | 2,466.0 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 790.8 | 179.4 | 4.41× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,750.4 | 850.0 | 4.41× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 34,787.3 | 7,877.4 | 4.42× faster |
| Output reuse: less | 8 × 3, float64 | 565.3 | 128.0 | 4.42× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 352.3 | 79.7 | 4.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,100.1 | 1,380.0 | 4.42× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 366.4 | 82.8 | 4.43× faster |
| take | 1,024 elements | 2,512.8 | 567.5 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| bincount | 1,024 elements | 1,407.3 | 317.5 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 777.3 | 175.1 | 4.44× faster |
| Arguments: unique equal nan | 512 elements | 13,725.2 | 3,090.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,250.5 | 1,400.0 | 4.46× faster |
| Output reuse: equal | 8 × 3, float64 | 582.8 | 130.5 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.1 | 1,500.0 | 4.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.5 | 1,500.0 | 4.47× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 356.3 | 79.7 | 4.47× faster |
| stack | 1,024 elements | 3,497.4 | 781.7 | 4.47× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,355.8 | 303.0 | 4.47× faster |
| interp.unordered | 1,024 elements | 55,548.1 | 12,384.9 | 4.49× faster |
| Output reuse: greater | 8 × 3, float64 | 656.5 | 146.3 | 4.49× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 852.0 | 189.8 | 4.49× faster |
| broadcast shapes | 1,024 elements | 1,361.5 | 303.3 | 4.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 780.7 | 173.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,599.9 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,599.9 | 800.0 | 4.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| broadcast shapes | 3 elements | 1,363.5 | 303.0 | 4.50× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,700.0 | 820.0 | 4.51× faster |
| count nonzero | 128 values, packed bool | 323.5 | 71.5 | 4.52× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,313.3 | 728.5 | 4.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,375.0 | 960.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,650.4 | 800.0 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,450.1 | 2,070.0 | 4.57× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,423.0 | 310.3 | 4.59× faster |
| zeros like: dtype=bool | 8 elements | 1,330.0 | 290.0 | 4.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 665.0 | 145.0 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,899.9 | 1,500.0 | 4.60× faster |
| cross | 1,024 × 3 | 30,146.5 | 6,546.6 | 4.60× faster |
| Array method: any | 1,024 elements | 1,836.5 | 398.5 | 4.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,450.0 | 2,050.5 | 4.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,665.3 | 795.3 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 8,299.9 | 1,800.0 | 4.61× faster |
| radians | 1,024 elements | 1,710.4 | 370.6 | 4.62× faster |
| deg2rad | 1,024 elements | 1,717.8 | 371.8 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,850.5 | 400.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,701.0 | 800.0 | 4.63× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,536.1 | 763.5 | 4.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,265.1 | 920.0 | 4.64× faster |
| linalg.norm | 1,024 elements | 1,616.2 | 348.5 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,683.2 | 578.5 | 4.64× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 561,343.1 | 120,991.4 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,347.7 | 504.7 | 4.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,900.0 | 3,200.0 | 4.66× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,839.6 | 1,037.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,670.5 | 7,426.7 | 4.67× faster |
| repeat | 3 elements | 1,218.8 | 260.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| Arguments: searchsorted right | 8 elements | 1,336.8 | 283.5 | 4.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,400.0 | 2,200.0 | 4.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,007.1 | 846.5 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 834.6 | 176.2 | 4.74× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,735.5 | 365.8 | 4.74× faster |
| fabs | 1,024 elements | 1,766.0 | 371.8 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,799.9 | 800.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,600.0 | 1,600.0 | 4.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,600.1 | 1,600.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,800.0 | 799.9 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 799.9 | 4.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.5 | 1,300.0 | 4.77× faster |
| amax | 1,024 elements | 1,948.5 | 407.9 | 4.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,180.5 | 6,310.1 | 4.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,199.9 | 1,500.0 | 4.80× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 4,130.5 | 860.2 | 4.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 800.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,850.4 | 800.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,850.4 | 800.0 | 4.81× faster |
| full like | 3 elements | 1,059.0 | 220.0 | 4.81× faster |
| squared length | 128 values, stepped bool | 376.0 | 78.0 | 4.82× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,312.1 | 271.9 | 4.83× faster |
| Output reuse: round | 512 × 3, float64 | 1,953.8 | 404.8 | 4.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,350.0 | 3,799.9 | 4.83× faster |
| count nonzero | 1,024 elements | 875.0 | 181.0 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 863.5 | 178.6 | 4.83× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,878.3 | 799.8 | 4.85× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,495.4 | 6,280.1 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 3D vector addition | existing row, tuple as left operand | 867.2 | 178.4 | 4.86× faster |
| Array protocol: iter | 1,024 int64 elements | 35,167.0 | 7,216.8 | 4.87× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,592.2 | 737.1 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 853.5 | 175.1 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,901.0 | 800.0 | 4.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,809.3 | 576.0 | 4.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 4,264.9 | 871.5 | 4.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 630.8 | 128.8 | 4.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,350.5 | 1,500.0 | 4.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,593.0 | 325.0 | 4.90× faster |
| Array method: sum | 3 elements | 700.8 | 142.8 | 4.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| linspace: dtype=int64 | 512 samples | 8,100.1 | 1,650.0 | 4.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 644.8 | 131.3 | 4.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,230.9 | 860.9 | 4.91× faster |
| zeros like: dtype=int | 8 elements | 1,180.0 | 240.0 | 4.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,961.8 | 1,212.5 | 4.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,305.5 | 265.2 | 4.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,710.5 | 6,420.1 | 4.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,450.0 | 1,100.0 | 4.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,360.1 | 880.0 | 4.95× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,713.6 | 4,582.5 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 881.5 | 177.8 | 4.96× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,542.9 | 4,537.2 | 4.97× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,427.1 | 1,696.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 8,200.0 | 1,650.0 | 4.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,979.8 | 799.2 | 4.98× faster |
| Arguments: index range | 512 × 3, float64 | 28,715.4 | 5,750.1 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,499.9 | 1,700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| zeros like: dtype=float | 8 elements | 1,350.0 | 270.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 8,000.1 | 1,600.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.1 | 1,400.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.1 | 1,400.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.5 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.5 | 700.0 | 5.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 650.3 | 130.0 | 5.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 649.8 | 129.3 | 5.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,550.0 | 1,700.0 | 5.03× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,765.2 | 2,140.0 | 5.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,160.0 | 230.3 | 5.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.0 | 2,200.0 | 5.05× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 20,885.2 | 4,135.7 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 8,099.9 | 1,600.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,100.0 | 1,600.0 | 5.06× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,611.0 | 318.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 749.9 | 5.07× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 193,883.0 | 38,142.1 | 5.08× faster |
| Array protocol: repr | 1,024 int64 elements | 49,268.3 | 9,690.2 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,920.1 | 770.0 | 5.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,802.4 | 746.5 | 5.09× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,065.7 | 2,168.8 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,458.6 | 481.3 | 5.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,140.2 | 2,765.1 | 5.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 25,127.1 | 4,912.3 | 5.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 651.5 | 127.3 | 5.12× faster |
| zeros like: dtype=bool | 512 elements | 1,485.1 | 290.0 | 5.12× faster |
| ones like | 1,024 elements | 1,645.0 | 321.0 | 5.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,691.1 | 525.0 | 5.13× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,663.2 | 2,860.5 | 5.13× faster |
| nonzero | 1,024 elements | 3,075.8 | 599.5 | 5.13× faster |
| Column-major output: add | 128 × 256, float64, transposed | 20,066.2 | 3,910.6 | 5.13× faster |
| Output reuse: radians | 512 × 3, float64 | 2,286.0 | 445.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,700.1 | 1,500.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,599.9 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,613.1 | 1,479.3 | 5.15× faster |
| 2D vector cross product | pre-existing rows | 522.0 | 101.4 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,250.5 | 1,600.0 | 5.16× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,013.6 | 777.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,300.1 | 1,600.0 | 5.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,089.5 | 788.3 | 5.19× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,207.5 | 232.5 | 5.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,308.7 | 829.3 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,900.0 | 750.5 | 5.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,505.8 | 289.5 | 5.20× faster |
| inner | 3 elements | 850.5 | 163.5 | 5.20× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 201,639.6 | 38,721.3 | 5.21× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,059.6 | 14,217.5 | 5.21× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,912.1 | 1,518.5 | 5.21× faster |
| amin | 1,024 elements | 1,937.5 | 371.7 | 5.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,450.0 | 470.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,299.9 | 1,400.0 | 5.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,299.9 | 1,400.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,650.4 | 700.0 | 5.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,106.7 | 595.3 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.1 | 2,200.0 | 5.23× faster |
| operator.matmul | 3 elements | 845.8 | 161.8 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,262.5 | 241.4 | 5.23× faster |
| random.randint | 1,024 elements | 13,794.5 | 2,637.3 | 5.23× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,681.8 | 1,085.3 | 5.24× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 60,476.9 | 11,547.7 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.1 | 2,250.5 | 5.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,400.0 | 1,600.0 | 5.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,365.1 | 830.0 | 5.26× faster |
| Output reuse: stack | 8 × 3, float64 | 2,753.8 | 522.5 | 5.27× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 183,517.1 | 34,753.3 | 5.28× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,232.3 | 233.3 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,815.0 | 720.0 | 5.30× faster |
| clip | 1,024 elements | 3,059.2 | 577.2 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,950.5 | 1,500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,499.9 | 1,600.0 | 5.31× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 188,735.4 | 35,516.8 | 5.31× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,836.1 | 721.8 | 5.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 2,200.0 | 5.32× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 619.5 | 116.3 | 5.33× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 618.0 | 116.0 | 5.33× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,815.6 | 716.0 | 5.33× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 186,897.6 | 35,006.8 | 5.34× faster |
| outer | 3 elements | 2,004.8 | 375.3 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 200,300.8 | 37,373.6 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,433.2 | 267.2 | 5.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,354.8 | 438.3 | 5.37× faster |
| flatnonzero | 1,024 elements | 3,792.6 | 702.8 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 9,200.1 | 1,700.0 | 5.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.5 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 183,928.6 | 33,856.5 | 5.43× faster |
| zeros like: dtype=float | 512 elements | 1,630.0 | 300.0 | 5.43× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,493.4 | 1,009.8 | 5.44× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 92,051.7 | 16,904.5 | 5.45× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,821.8 | 699.5 | 5.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 672.5 | 123.0 | 5.47× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,203.6 | 1,498.8 | 5.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,599.9 | 1,200.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 700.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,255.1 | 1,680.0 | 5.51× faster |
| linspace: dtype=float64 | 512 samples | 6,760.1 | 1,225.0 | 5.52× faster |
| around | 1,024 elements | 1,935.5 | 350.3 | 5.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,300.1 | 1,500.0 | 5.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,305.9 | 958.6 | 5.54× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,387.5 | 609.8 | 5.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,670.1 | 660.0 | 5.56× faster |
| zeros like: dtype=int | 512 elements | 1,670.0 | 300.0 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,510.1 | 630.0 | 5.57× faster |
| moveaxis | 1 × 3 | 3,403.3 | 610.8 | 5.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,402.6 | 789.8 | 5.57× faster |
| broadcast to | 1,024 elements | 3,336.6 | 596.5 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,102.8 | 729.7 | 5.62× faster |
| moveaxis | 16 × 64 | 3,461.1 | 615.5 | 5.62× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 44,212.2 | 7,857.6 | 5.63× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,967.3 | 882.8 | 5.63× faster |
| stack | 3 elements | 2,587.9 | 459.9 | 5.63× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,968.1 | 702.3 | 5.65× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,969.8 | 702.0 | 5.65× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,300.0 | 406.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,541.1 | 1,153.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 650.0 | 5.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 650.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,400.5 | 1,300.0 | 5.69× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 649.9 | 5.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,464.9 | 782.8 | 5.70× faster |
| array | 1,024 elements | 27,463.9 | 4,800.9 | 5.72× faster |
| round | 1,024 elements | 1,779.7 | 310.7 | 5.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,728.2 | 474.2 | 5.75× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,978.6 | 691.5 | 5.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,700.0 | 2,200.0 | 5.77× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,645.3 | 976.3 | 5.78× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,852.6 | 665.3 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,950.0 | 1,200.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,950.5 | 1,200.0 | 5.79× faster |
| prod | 1,024 elements | 2,751.8 | 475.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,550.0 | 1,300.0 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.6 | 2,200.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.1 | 1,200.0 | 5.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.5 | 1,200.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,850.5 | 2,200.0 | 5.84× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,775.9 | 1,159.0 | 5.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,529.0 | 603.5 | 5.85× faster |
| 3D vector dot product | pre-existing rows | 594.9 | 101.6 | 5.86× faster |
| linspace: dtype=bool | 512 samples | 7,330.1 | 1,250.1 | 5.86× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 9,399.9 | 1,601.0 | 5.87× faster |
| 2D vector dot product | pre-existing rows | 597.2 | 101.7 | 5.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,900.5 | 1,000.0 | 5.90× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,101.6 | 694.8 | 5.90× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 234,873.6 | 39,759.9 | 5.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,550.4 | 600.0 | 5.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,700.1 | 1,300.0 | 5.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,900.0 | 1,500.0 | 5.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,721.5 | 458.2 | 5.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 1,900.0 | 5.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,570.0 | 600.0 | 5.95× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,109.3 | 688.8 | 5.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,003.6 | 670.7 | 5.97× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,000.0 | 500.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| argwhere | 1,024 elements | 6,141.7 | 1,023.3 | 6.00× faster |
| broadcast to | 3 elements | 3,020.5 | 501.3 | 6.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,620.1 | 600.0 | 6.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,600.0 | 6.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,574.2 | 3,890.7 | 6.06× faster |
| ravel multi index | 1,024 elements | 5,279.8 | 869.8 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,147.4 | 1,011.3 | 6.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,700.5 | 1,100.0 | 6.09× faster |
| dot | 3 elements | 633.6 | 103.6 | 6.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,995.1 | 650.0 | 6.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,000.1 | 1,300.0 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,516.0 | 3,801.2 | 6.19× faster |
| indices | 32 × 32 | 3,954.3 | 638.8 | 6.19× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,207.3 | 517.8 | 6.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,285.0 | 530.0 | 6.20× faster |
| Output reuse: sum | 512 × 3, float64 | 9,118.9 | 1,469.0 | 6.21× faster |
| meshgrid | two 32-element vectors | 17,488.5 | 2,810.0 | 6.22× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,107.6 | 1,141.3 | 6.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,287.6 | 1,008.6 | 6.23× faster |
| Arguments: interp period | 8 elements | 12,049.4 | 1,932.8 | 6.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,067.6 | 652.4 | 6.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.1 | 680.0 | 6.24× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,065.0 | 331.0 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,432.9 | 389.9 | 6.24× faster |
| Output reuse: stack | 512 × 3, float64 | 7,541.9 | 1,208.5 | 6.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,130.1 | 1,140.0 | 6.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,200.1 | 1,150.0 | 6.26× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 151,678.3 | 24,184.1 | 6.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,276.3 | 838.3 | 6.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,980.5 | 631.3 | 6.31× faster |
| linalg.det | 32 × 32 | 10,563.2 | 1,669.0 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| ones | 3 elements | 928.9 | 145.8 | 6.37× faster |
| linspace: endpoint=False | 512 samples | 5,490.1 | 860.0 | 6.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,299.9 | 1,300.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,399.9 | 1,000.0 | 6.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 52,989.8 | 8,256.6 | 6.42× faster |
| around | 3 elements | 1,349.8 | 210.0 | 6.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,665.3 | 258.2 | 6.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,351.2 | 364.1 | 6.46× faster |
| Array method: mean | 1,024 elements | 3,287.6 | 508.3 | 6.47× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,499.9 | 849.9 | 6.47× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,814.3 | 896.0 | 6.49× faster |
| determinant | 32 × 32 | 10,825.7 | 1,667.8 | 6.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 9,313.1 | 1,429.5 | 6.51× faster |
| linspace: retstep=True | 512 samples | 6,205.1 | 950.0 | 6.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,264.8 | 193.0 | 6.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,150.5 | 2,300.0 | 6.59× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,335.1 | 3,236.3 | 6.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 499.9 | 6.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,100.1 | 620.0 | 6.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,600.1 | 1,300.0 | 6.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,705.5 | 257.8 | 6.62× faster |
| 3D vector squared length | pre-existing rows | 644.7 | 97.4 | 6.62× faster |
| Output reuse: add | 32,768 elements, packed float64 | 18,970.5 | 2,864.5 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| argsort | 3 elements, non-monotonic | 1,695.5 | 255.8 | 6.63× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,686.9 | 1,307.5 | 6.64× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,266.3 | 3,049.8 | 6.65× faster |
| hstack | 3 elements | 1,610.7 | 242.2 | 6.65× faster |
| ones like | 3 elements | 1,295.8 | 194.8 | 6.65× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 744.0 | 111.8 | 6.65× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,795.1 | 1,320.0 | 6.66× faster |
| unique: return index | 512 elements | 16,630.2 | 2,495.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,475.2 | 1,870.0 | 6.67× faster |
| 2D vector squared length | pre-existing rows | 643.2 | 96.4 | 6.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,699.9 | 1,000.0 | 6.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 500.0 | 6.70× faster |
| Output reuse: cumprod | 512 × 3, float64 | 10,031.7 | 1,495.3 | 6.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,050.0 | 900.0 | 6.72× faster |
| squared length | 3 elements | 675.8 | 100.3 | 6.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,399.9 | 800.0 | 6.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,500.0 | 1,700.0 | 6.76× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,653.8 | 539.3 | 6.78× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 499.9 | 6.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,665.6 | 538.0 | 6.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,725.4 | 253.1 | 6.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.6 | 600.0 | 6.83× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,610.2 | 1,840.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,500.0 | 800.0 | 6.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,729.3 | 250.8 | 6.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 70,486.1 | 10,210.1 | 6.90× faster |
| ptp | 3 elements | 2,355.5 | 340.0 | 6.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 942.5 | 136.0 | 6.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,100.6 | 1,600.0 | 6.94× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,395.8 | 345.0 | 6.94× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,756.6 | 1,259.8 | 6.95× faster |
| zeros like | 1,024 elements | 1,540.3 | 220.7 | 6.98× faster |
| expand dims | 3 elements | 2,034.5 | 290.3 | 7.01× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 192,448.0 | 27,339.9 | 7.04× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 165,368.5 | 23,492.1 | 7.04× faster |
| mod | 1,024 elements | 7,677.9 | 1,089.5 | 7.05× faster |
| remainder | 1,024 elements | 7,614.7 | 1,080.0 | 7.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,650.0 | 800.0 | 7.06× faster |
| Arguments: index range | 8 × 3, float64 | 3,340.8 | 471.0 | 7.09× faster |
| diagflat | 32 elements | 4,660.6 | 657.0 | 7.09× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 900.0 | 7.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,070.1 | 570.0 | 7.14× faster |
| isneginf | 3 elements | 1,314.0 | 184.0 | 7.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.5 | 900.0 | 7.17× faster |
| take | 3 elements | 1,311.3 | 182.8 | 7.17× faster |
| split | 1,024 elements | 11,052.9 | 1,533.3 | 7.21× faster |
| searchsorted | 3 elements | 1,398.3 | 193.8 | 7.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,500.6 | 900.0 | 7.22× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,855.9 | 945.5 | 7.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,718.8 | 650.0 | 7.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,380.1 | 740.0 | 7.27× faster |
| interp.periodic | 3 elements | 11,326.7 | 1,556.8 | 7.28× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,889.1 | 259.4 | 7.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,650.0 | 500.0 | 7.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 500.0 | 7.30× faster |
| Output reuse: amin | 512 × 3, float64 | 20,378.3 | 2,785.3 | 7.32× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 187,414.1 | 25,603.4 | 7.32× faster |
| expand dims | 1,024 elements | 2,048.3 | 279.8 | 7.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 600.0 | 7.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.5 | 600.0 | 7.33× faster |
| Output reuse: amax | 512 × 3, float64 | 19,676.6 | 2,681.5 | 7.34× faster |
| Array protocol: contains | 1,024 int64 elements | 2,250.2 | 306.4 | 7.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,662.5 | 362.3 | 7.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 1,600.0 | 7.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 499.9 | 7.40× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 174,064.9 | 23,514.1 | 7.40× faster |
| zeros like | 3 elements | 1,160.5 | 156.5 | 7.42× faster |
| squared length | 16,384 values, stepped bool | 5,532.8 | 743.8 | 7.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,651.0 | 8,670.1 | 7.46× faster |
| linspace | 1,024 elements | 7,461.6 | 1,000.4 | 7.46× faster |
| random.uniform | 3 elements | 2,049.3 | 274.5 | 7.47× faster |
| array split | 1,024 elements | 9,496.9 | 1,270.3 | 7.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.8 | 227.3 | 7.48× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,940.2 | 1,060.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| indices | 2 × 2 | 2,755.5 | 366.8 | 7.51× faster |
| diagflat | 3 elements | 4,226.6 | 561.5 | 7.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,772.7 | 633.6 | 7.53× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,210.5 | 426.0 | 7.54× faster |
| Array method: mean | 3 elements | 2,857.5 | 376.3 | 7.59× faster |
| split | 3 elements | 10,023.2 | 1,319.0 | 7.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,799.9 | 500.0 | 7.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,827.0 | 633.6 | 7.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 800.0 | 7.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,675.1 | 480.0 | 7.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 600.0 | 7.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 900.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 13,800.5 | 1,800.0 | 7.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,610.1 | 470.0 | 7.68× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,850.5 | 500.0 | 7.70× faster |
| argmin | 3 elements | 1,502.5 | 195.0 | 7.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,781.3 | 490.5 | 7.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 17,001.0 | 2,199.9 | 7.73× faster |
| array split | 3 elements | 8,899.6 | 1,150.5 | 7.74× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,881.2 | 9,270.1 | 7.75× faster |
| argmax | 3 elements | 1,528.3 | 197.0 | 7.76× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 57,985.9 | 7,470.2 | 7.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,740.0 | 480.0 | 7.79× faster |
| meshgrid | two 3-element vectors | 15,716.5 | 2,015.3 | 7.80× faster |
| operator.divmod | 1,024 elements | 10,291.7 | 1,313.4 | 7.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 3,300.0 | 7.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,500.0 | 700.0 | 7.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,000.0 | 1,400.0 | 7.86× faster |
| sum | 1,024 elements | 2,110.7 | 268.4 | 7.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| integer divmod | 1,024 elements, int64 | 9,596.3 | 1,216.8 | 7.89× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,635.1 | 710.0 | 7.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,485.1 | 690.0 | 7.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,070.0 | 260.0 | 7.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 450.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.1 | 900.0 | 8.00× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 274,084.7 | 34,201.8 | 8.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,240.4 | 1,027.4 | 8.02× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,272.0 | 1,029.3 | 8.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,050.4 | 500.0 | 8.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.1 | 900.0 | 8.11× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,265.6 | 519.5 | 8.21× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,775.0 | 215.2 | 8.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,610.0 | 680.0 | 8.25× faster |
| round | 3 elements | 1,350.1 | 163.6 | 8.25× faster |
| linspace: dtype=int64 | 8 samples | 6,800.1 | 820.0 | 8.29× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 28,508.2 | 3,430.6 | 8.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 500.5 | 8.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 500.0 | 8.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,201.0 | 500.0 | 8.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,899.9 | 700.0 | 8.43× faster |
| Output reuse: prod | 512 × 3, float64 | 9,640.6 | 1,137.0 | 8.48× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,316.5 | 861.7 | 8.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: std | 512 × 3, float64 | 29,712.2 | 3,495.1 | 8.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,120.5 | 3,650.1 | 8.53× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,770.2 | 1,380.0 | 8.53× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,700.0 | 550.5 | 8.54× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 12,955.9 | 1,510.5 | 8.58× faster |
| Output reuse: amax | 8 × 3, float64 | 2,730.8 | 318.3 | 8.58× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 765.6 | 89.1 | 8.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 500.0 | 8.60× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 766.4 | 89.1 | 8.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,600.0 | 3,200.0 | 8.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 400.0 | 8.62× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 38,194.3 | 4,422.8 | 8.64× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 757.8 | 87.5 | 8.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 758.6 | 87.5 | 8.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 788.3 | 89.1 | 8.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,305.1 | 260.0 | 8.87× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,725.5 | 3,570.1 | 8.89× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,299.8 | 258.0 | 8.91× faster |
| cumsum | 3 elements | 2,237.8 | 250.3 | 8.94× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,276.6 | 478.0 | 8.95× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 34,550.6 | 3,850.1 | 8.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,499.9 | 500.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 500.0 | 9.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 780.5 | 85.9 | 9.09× faster |
| tile | 1,024 elements | 4,277.1 | 470.0 | 9.10× faster |
| Output reuse: amin | 8 × 3, float64 | 2,843.0 | 311.8 | 9.12× faster |
| linspace: endpoint=False | 8 samples | 4,765.1 | 520.0 | 9.16× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,420.1 | 590.1 | 9.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,621.1 | 284.8 | 9.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,699.9 | 400.0 | 9.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,847.1 | 1,495.7 | 9.26× faster |
| prod | 3 elements | 1,586.3 | 171.3 | 9.26× faster |
| Arguments: std correction | 512 × 3, float64 | 32,940.5 | 3,550.1 | 9.28× faster |
| clip | 3 elements | 2,427.4 | 258.2 | 9.40× faster |
| linspace: dtype=bool | 8 samples | 6,395.1 | 680.0 | 9.40× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,878.0 | 1,685.3 | 9.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,916.8 | 309.0 | 9.44× faster |
| isposinf | 3 elements | 1,756.0 | 185.8 | 9.45× faster |
| linspace: dtype=float64 | 8 samples | 5,975.1 | 630.0 | 9.48× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,618.5 | 170.3 | 9.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,160.1 | 750.0 | 9.55× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,588.0 | 166.3 | 9.55× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,325.4 | 3,165.1 | 9.58× faster |
| Array method: all | 3 elements | 1,356.2 | 141.4 | 9.59× faster |
| cumprod | 3 elements | 1,923.3 | 200.4 | 9.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 33,651.0 | 3,500.0 | 9.61× faster |
| Output reuse: prod | 8 × 3, float64 | 2,197.0 | 228.0 | 9.64× faster |
| Output reuse: sum | 8 × 3, float64 | 2,258.3 | 234.3 | 9.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,607.8 | 270.5 | 9.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,655.5 | 275.0 | 9.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,605.1 | 580.0 | 9.66× faster |
| Output reuse: mean | 512 × 3, float64 | 12,140.9 | 1,255.0 | 9.67× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,105.5 | 3,090.0 | 9.74× faster |
| Output reuse: var | 512 × 3, float64 | 28,531.7 | 2,914.8 | 9.79× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,280.8 | 231.0 | 9.87× faster |
| linspace: retstep=True | 8 samples | 5,450.1 | 550.0 | 9.91× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 34,393.8 | 3,438.3 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,950.4 | 2,990.0 | 10.02× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 686.3 | 68.5 | 10.02× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,225.1 | 620.0 | 10.04× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 696.3 | 69.2 | 10.06× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,641.3 | 261.5 | 10.10× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,860.1 | 580.0 | 10.10× faster |
| unique: return index | 8 elements | 6,570.1 | 650.0 | 10.11× faster |
| Output reuse: round | 8 × 3, float64 | 1,372.0 | 135.5 | 10.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,122.7 | 305.5 | 10.22× faster |
| Arguments: var correction | 512 × 3, float64 | 31,755.5 | 3,100.1 | 10.24× faster |
| var | 1,024 elements | 13,118.5 | 1,276.8 | 10.27× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,563.0 | 151.7 | 10.30× faster |
| squared distance | 3 elements | 1,113.3 | 107.2 | 10.39× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,238.8 | 214.5 | 10.44× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 16,755.2 | 1,600.0 | 10.47× faster |
| 3D vector squared distance | pre-existing rows | 1,071.9 | 102.2 | 10.49× faster |
| 2D vector squared distance | pre-existing rows | 1,068.1 | 101.8 | 10.49× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,400.8 | 227.5 | 10.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,957.9 | 278.9 | 10.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,234.6 | 1,247.3 | 10.61× faster |
| Output reuse: all | 512 × 3, float64 | 8,231.9 | 775.5 | 10.61× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,560.0 | 241.0 | 10.62× faster |
| std | 1,024 elements | 14,180.7 | 1,334.3 | 10.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,164.5 | 297.3 | 10.64× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,399.5 | 225.3 | 10.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,001.1 | 1,500.0 | 10.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,424.5 | 1,813.0 | 10.71× faster |
| mean | 1,024 elements | 3,636.1 | 339.3 | 10.72× faster |
| linalg.det | 3 × 3 | 3,237.0 | 299.9 | 10.79× faster |
| determinant | 3 × 3 | 3,285.5 | 303.6 | 10.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 600.0 | 10.83× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,820.0 | 260.0 | 10.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,801.1 | 1,450.0 | 10.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,126.3 | 378.5 | 10.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,564.7 | 1,235.2 | 10.98× faster |
| Output reuse: all | 8 × 3, float64 | 2,278.3 | 207.0 | 11.01× faster |
| Output reuse: any | 8 × 3, float64 | 2,247.8 | 204.0 | 11.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,328.8 | 119.0 | 11.17× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,798.0 | 250.3 | 11.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,650.5 | 1,400.0 | 11.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,690.0 | 240.0 | 11.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,801.1 | 1,400.0 | 11.29× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,820.8 | 338.5 | 11.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,908.3 | 345.0 | 11.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,473.3 | 1,717.0 | 11.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,100.5 | 1,500.0 | 11.40× faster |
| any | 3 elements | 2,451.3 | 213.8 | 11.47× faster |
| integer remainder | 1,024 elements, int64 | 7,943.9 | 690.2 | 11.51× faster |
| 3D vector length (norm) | pre-existing rows | 1,428.0 | 123.7 | 11.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,892.0 | 1,197.7 | 11.60× faster |
| 2D vector length (norm) | pre-existing rows | 1,427.9 | 123.1 | 11.60× faster |
| integer mod | 1,024 elements, int64 | 8,407.6 | 721.7 | 11.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,850.0 | 500.0 | 11.70× faster |
| amax | 3 elements | 1,659.0 | 141.6 | 11.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,773.3 | 236.5 | 11.73× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,325.6 | 368.3 | 11.74× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,100.1 | 600.0 | 11.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.1 | 599.9 | 11.84× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,548.0 | 716.1 | 11.94× faster |
| integer floor divide | 1,024 elements, int64 | 8,066.0 | 670.4 | 12.03× faster |
| amin | 3 elements | 1,705.0 | 141.3 | 12.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,950.5 | 1,400.0 | 12.11× faster |
| sum | 3 elements | 1,728.9 | 141.6 | 12.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,101.0 | 1,400.0 | 12.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,101.0 | 1,400.0 | 12.21× faster |
| Output reuse: take | 8 × 3, float64 | 1,863.5 | 152.0 | 12.26× faster |
| unique: return index, return counts, return inverse | 512 elements | 38,460.5 | 3,130.1 | 12.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 500.0 | 12.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 600.0 | 12.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,556.5 | 1,097.7 | 12.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,918.6 | 720.0 | 12.39× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 67,241.0 | 5,400.1 | 12.45× faster |
| operator.floordiv | 1,024 elements | 8,190.7 | 651.9 | 12.56× faster |
| random.seed | seed value | 1,495.5 | 118.8 | 12.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,660.1 | 370.0 | 12.59× faster |
| Arguments: unique options | 512 elements | 38,975.6 | 3,090.0 | 12.61× faster |
| 2D vector distance | pre-existing rows | 2,018.0 | 159.8 | 12.63× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,119.0 | 246.0 | 12.68× faster |
| isclose | 1,024 elements | 21,095.3 | 1,663.5 | 12.68× faster |
| unravel index | 1,024 elements | 15,787.0 | 1,241.8 | 12.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,360.1 | 420.0 | 12.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| linalg.norm | 3 elements | 1,508.4 | 117.1 | 12.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 60,370.9 | 4,680.1 | 12.90× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,709.2 | 207.2 | 13.08× faster |
| any | 1,024 elements | 2,893.0 | 219.3 | 13.19× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,174.6 | 315.5 | 13.23× faster |
| 3D vector distance | pre-existing rows | 2,013.3 | 152.0 | 13.25× faster |
| distance | 3 elements | 2,088.1 | 156.3 | 13.36× faster |
| Output reuse: clip | 8 × 3, float64 | 2,684.0 | 200.0 | 13.42× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 72,221.2 | 5,360.1 | 13.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,600.0 | 2,100.0 | 13.62× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 11,063.4 | 808.8 | 13.68× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,583.0 | 115.5 | 13.71× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,581.3 | 261.0 | 13.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,150.0 | 1,100.0 | 13.77× faster |
| Output reuse: any | 512 × 3, float64 | 7,474.6 | 536.0 | 13.95× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 65,606.0 | 4,615.1 | 14.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,501.0 | 2,000.0 | 14.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,800.0 | 2,300.0 | 14.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,516.6 | 245.5 | 14.32× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,438.9 | 1,076.6 | 14.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 20,535.3 | 1,420.0 | 14.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,440.6 | 236.3 | 14.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,700.6 | 1,900.5 | 14.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,299.9 | 500.0 | 14.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,299.9 | 500.0 | 14.60× faster |
| 3D vector normalization | pre-existing rows | 2,300.1 | 156.9 | 14.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,149.9 | 1,100.0 | 14.68× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,678.6 | 250.3 | 14.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,350.0 | 500.0 | 14.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,250.5 | 1,100.0 | 14.77× faster |
| 2D vector normalization | pre-existing rows | 2,315.4 | 156.5 | 14.79× faster |
| all | 3 elements | 2,219.7 | 149.5 | 14.85× faster |
| mean | 3 elements | 3,221.3 | 216.5 | 14.88× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,172.3 | 145.8 | 14.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,401.0 | 1,100.0 | 14.91× faster |
| argwhere | 3 elements | 2,881.3 | 193.0 | 14.93× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,903.0 | 193.0 | 15.04× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 3,172.3 | 210.5 | 15.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,701.0 | 1,100.0 | 15.18× faster |
| nansum | 1,024 elements, finite/NaN | 8,144.4 | 534.8 | 15.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,523.1 | 231.2 | 15.24× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,830.1 | 250.0 | 15.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,700.5 | 500.0 | 15.40× faster |
| normalize | 3 elements | 2,321.5 | 149.2 | 15.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,250.0 | 1,100.0 | 15.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,250.5 | 1,100.0 | 15.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,700.0 | 1,000.0 | 15.70× faster |
| allclose | 1,024 elements | 27,942.7 | 1,767.5 | 15.81× faster |
| tile | 3 elements | 3,648.6 | 228.3 | 15.98× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 18,258.8 | 1,132.0 | 16.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,401.0 | 3,850.1 | 16.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,596.1 | 219.5 | 16.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,652.0 | 222.3 | 16.43× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,586.0 | 3,800.1 | 16.47× faster |
| roll | 1,024 elements | 9,512.1 | 577.3 | 16.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,441.0 | 3,880.1 | 16.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,045.4 | 1,620.0 | 16.69× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,350.1 | 260.0 | 16.73× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 64,711.0 | 3,860.1 | 16.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,461.0 | 3,930.1 | 16.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,856.0 | 3,890.1 | 16.93× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 67,311.0 | 3,920.1 | 17.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,050.0 | 800.0 | 17.56× faster |
| linspace | 3 elements | 6,112.1 | 346.8 | 17.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,464.5 | 1,943.8 | 17.73× faster |
| roll | 3 elements | 8,846.6 | 497.5 | 17.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,840.9 | 3,365.0 | 17.78× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,499.9 | 1,200.0 | 17.92× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,455.4 | 1,420.0 | 17.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,350.0 | 800.0 | 17.94× faster |
| random.randint | 3 elements | 6,518.6 | 357.3 | 18.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,420.4 | 1,390.1 | 18.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,101.0 | 1,200.0 | 18.42× faster |
| Array protocol: contains | 3 int64 elements | 1,785.3 | 95.7 | 18.66× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 206,570.7 | 11,043.4 | 18.71× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,525.3 | 294.3 | 18.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 26,815.5 | 1,420.0 | 18.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 5,257.9 | 278.1 | 18.91× faster |
| sum | 16,384 values, packed bool | 9,992.2 | 526.8 | 18.97× faster |
| nanmin | 3 elements, finite/NaN | 3,402.6 | 176.8 | 19.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,879.3 | 148.5 | 19.39× faster |
| unique: axis=0, return counts | 512 × 2 | 224,613.5 | 11,555.1 | 19.44× faster |
| nanmax | 3 elements, finite/NaN | 3,357.5 | 172.5 | 19.46× faster |
| sum | 128 values, packed bool | 2,632.3 | 135.0 | 19.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 356,815.5 | 18,145.2 | 19.66× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,540.3 | 281.5 | 19.68× faster |
| unique: axis=0, return index | 512 × 2 | 263,504.0 | 13,145.2 | 20.05× faster |
| in-place mod | 1,024 elements | 8,199.9 | 400.0 | 20.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,600.5 | 700.0 | 20.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,600.5 | 700.0 | 20.86× faster |
| Output reuse: mean | 8 × 3, float64 | 4,912.1 | 232.5 | 21.13× faster |
| Output reuse: var | 8 × 3, float64 | 11,092.7 | 525.0 | 21.13× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,240.3 | 910.0 | 21.14× faster |
| unique | 1,024 elements | 12,615.2 | 595.8 | 21.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 262,794.0 | 11,900.2 | 22.08× faster |
| Arguments: var correction | 8 × 3, float64 | 11,893.2 | 527.3 | 22.55× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 30,661.0 | 1,329.8 | 23.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 13,023.4 | 563.0 | 23.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,726.0 | 2,780.1 | 23.28× faster |
| Arguments: unique equal nan | 8 elements | 12,213.2 | 522.5 | 23.37× faster |
| unique: return counts | 8 elements | 13,340.2 | 570.0 | 23.40× faster |
| Output reuse: std | 8 × 3, float64 | 11,857.7 | 506.5 | 23.41× faster |
| mean method: out | 512 × 4 × 3, float64 | 65,716.1 | 2,770.1 | 23.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,951.9 | 500.0 | 23.90× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 56,995.8 | 2,350.1 | 24.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,165.9 | 2,395.1 | 24.29× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,622.6 | 267.5 | 24.76× faster |
| unique with inverse indices | 8 elements, int64, reversed | 17,400.5 | 700.0 | 24.86× faster |
| allclose | 16 × 16, strided float64, broadcast column | 26,808.2 | 1,078.3 | 24.86× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,523.1 | 254.2 | 25.66× faster |
| Arguments: std correction | 8 × 3, float64 | 12,605.4 | 472.0 | 26.71× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,566.5 | 506.5 | 26.78× faster |
| Arguments: unique options | 8 elements | 23,151.1 | 863.3 | 26.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 25,230.4 | 940.1 | 26.84× faster |
| nansum | 3 elements, finite/NaN | 4,620.3 | 171.8 | 26.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,592.4 | 464.0 | 27.14× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,400.0 | 600.0 | 27.33× faster |
| isclose | 16 × 16, strided float64, broadcast column | 26,710.7 | 973.8 | 27.43× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,600.5 | 600.0 | 27.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,160.9 | 1,940.1 | 28.95× faster |
| unique | 3 elements | 8,900.1 | 298.1 | 29.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,000.0 | 500.0 | 30.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,486.0 | 2,020.0 | 30.44× faster |
| isclose | 16 × 16, strided int64, broadcast column | 24,809.4 | 812.8 | 30.52× faster |
| sum method: out | 512 × 4 × 3, float64 | 62,590.9 | 2,010.0 | 31.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,390.9 | 1,720.0 | 32.20× faster |
| unique: return counts | 512 elements | 16,920.2 | 500.0 | 33.84× faster |
| isclose | 3 elements | 21,990.1 | 576.8 | 38.12× faster |
| std | 3 elements | 12,238.4 | 266.0 | 46.01× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 145,810.2 | 2,529.5 | 57.64× faster |
| allclose | 3 elements | 20,116.3 | 343.5 | 58.56× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,835.9 | 949.3 | 60.92× faster |
| var | 3 elements | 11,074.2 | 180.5 | 61.35× faster |
| unique: axis=0, return index | 8 × 2 | 51,260.8 | 810.0 | 63.28× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,396.0 | 935.0 | 69.94× faster |
| unique: axis=0, return counts | 8 × 2 | 58,795.9 | 810.0 | 72.59× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 29,094.7 | 257.8 | 112.86× faster |
| 3D vector cross product | pre-existing rows | 21,574.8 | 153.7 | 140.37× faster |
| cross | 3 elements | 21,954.3 | 155.3 | 141.37× faster |
| Array protocol: repr | 3 int64 elements | 35,191.0 | 167.9 | 209.59× faster |
| coplanar | 4 points | 28,835.4 | 70.0 | 411.93× faster |
| coplanar | 1,024 points | 1,336,211.0 | 1,727.8 | 773.36× faster |
| get vector math | Python setting | — | 86.9 | — |
| set vector math | Python setting | — | 90.4 | — |
| vector math | Python setting | — | 1,951.6 | — |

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
