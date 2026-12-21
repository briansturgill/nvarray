# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-21 10:58 Mountain Standard Time on **fluffy**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2361/2437**
Output reuse at or above 2.0× NumPy: **445/620**
Median nvarray vs NumPy: **3.01× faster** · Average nvarray vs NumPy: **4.73× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,307.0 | 13,332.0 | 5.78× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,307.8 | 13,207.0 | 5.72× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,395.7 | 6,905.5 | 2.88× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,435.2 | 6,889.1 | 2.83× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 125,940.0 | 329,606.5 | 2.62× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 122,008.8 | 300,656.8 | 2.46× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 105,961.0 | 256,496.0 | 2.42× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 108,468.0 | 253,354.0 | 2.34× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 279,507.0 | 649,879.2 | 2.33× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 114,753.5 | 263,825.7 | 2.30× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 113,432.7 | 260,060.7 | 2.29× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,358.2 | 5,269.0 | 2.23× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 122,777.5 | 273,263.5 | 2.23× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 116,462.8 | 245,120.3 | 2.10× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,012.5 | 4,121.5 | 2.05× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,303.5 | 4,587.9 | 1.99× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,161.7 | 4,292.6 | 1.99× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 207,991.0 | 409,199.5 | 1.97× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,169.5 | 4,265.6 | 1.97× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 124,771.0 | 241,368.0 | 1.93× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,160.9 | 4,087.1 | 1.89× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,162.9 | 4,087.9 | 1.89× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,446.3 | 4,558.8 | 1.86× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 104,114.2 | 193,633.0 | 1.86× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 128,742.5 | 238,667.0 | 1.85× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 586.7 | 1,087.1 | 1.85× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 585.9 | 1,078.5 | 1.84× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,093.5 | 3,846.5 | 1.84× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,162.9 | 3,937.1 | 1.82× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 552.0 | 996.1 | 1.80× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,120.3 | 3,814.2 | 1.80× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,035.3 | 3,627.2 | 1.78× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,171.1 | 3,793.0 | 1.75× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,443.5 | 4,250.8 | 1.74× slower |
| 2D clip with broadcast row **NumPy wins** | 512 × 3, float64, row bounds | 5,780.2 | 9,979.8 | 1.73× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,197.8 | 3,778.3 | 1.72× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 105,618.2 | 177,604.7 | 1.68× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,682.3 | 6,159.5 | 1.67× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,938.5 | 3,140.8 | 1.62× slower |
| interp **NumPy wins** | 16 × 16, strided float64 queries, 128 samples | 3,894.0 | 6,056.8 | 1.56× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,535.7 | 3,714.7 | 1.46× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,018.5 | 2,847.0 | 1.41× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,599.8 | 3,666.5 | 1.41× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 765.2 | 1.40× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 764.8 | 1.40× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,335.9 | 3,230.1 | 1.38× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,332.8 | 3,186.3 | 1.37× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,332.8 | 3,177.7 | 1.36× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 243,113.7 | 331,159.8 | 1.36× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,462.9 | 3,348.4 | 1.36× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,463.7 | 3,348.0 | 1.36× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,434.0 | 3,191.8 | 1.31× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 660.2 | 847.3 | 1.28× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 4,253.8 | 5,357.8 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 662.5 | 818.0 | 1.23× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 728.5 | 843.8 | 1.16× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 775.4 | 887.5 | 1.14× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 772.3 | 882.4 | 1.14× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 737.9 | 842.2 | 1.14× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 10,013.3 | 11,342.7 | 1.13× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 735.5 | 830.1 | 1.13× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,293.8 | 10,364.1 | 1.12× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 773.4 | 858.6 | 1.11× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,041.8 | 9,843.0 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 88.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 88.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.5 | 86.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.5 | 86.2 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,806.5 | 7,067.0 | 1.04× slower |
| log10 **NumPy wins** | 1,024 elements | 4,724.8 | 4,846.7 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,725.7 | 6,838.3 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 6,850.7 | 6,959.9 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 6,500.0 | 6,599.9 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,850.4 | 6,954.5 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 200.2 | 201.1 | 1.00× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,400.0 | 9,400.1 | 1.00× slower |
| arcsin | 1,024 elements | 4,385.5 | 4,384.5 | 1.00× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,628.2 | 10,615.2 | 1.00× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,451.0 | 4,421.2 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.8 | 53.4 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,129.2 | 10,046.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,128.5 | 6,071.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.2 | 50.7 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,038.3 | 6,962.3 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,324.0 | 4,276.2 | 1.01× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,541.5 | 4,487.7 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,485.8 | 4,428.7 | 1.01× faster |
| sinh | 1,024 elements | 5,224.2 | 5,156.5 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,498.2 | 4,439.8 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,235.8 | 7,131.7 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,685.3 | 8,507.2 | 1.02× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,646.9 | 13,350.0 | 1.02× faster |
| log1p | 1,024 elements | 4,865.0 | 4,759.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.1 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,202.3 | 3,131.7 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 8,000.1 | 1.02× faster |
| log | 1,024 elements | 3,152.5 | 3,068.5 | 1.03× faster |
| arctan | 1,024 elements | 3,610.5 | 3,512.2 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,320.0 | 10,037.5 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,936.0 | 11,602.5 | 1.03× faster |
| log2 | 1,024 elements | 3,141.0 | 3,051.2 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,799.9 | 6,600.1 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 11,200.0 | 1.03× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,684.8 | 2,603.1 | 1.03× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,573.5 | 5,402.8 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,459.5 | 5,282.2 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,278.0 | 5,098.3 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 9,025.5 | 8,713.5 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,133.5 | 3,989.3 | 1.04× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,666.4 | 2,571.1 | 1.04× faster |
| expm1 | 1,024 elements | 2,997.0 | 2,881.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 9,000.0 | 1.04× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 14,384.4 | 13,737.1 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.9 | 78.2 | 1.05× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 14,368.4 | 13,708.2 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,000.0 | 9,500.0 | 1.05× faster |
| exp | 1,024 elements | 2,330.2 | 2,211.5 | 1.05× faster |
| arccos | 1,024 elements | 4,602.6 | 4,349.6 | 1.06× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 15,000.9 | 14,158.3 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,999.9 | 1.06× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,611.4 | 8,093.8 | 1.06× faster |
| sin out **Below 2.0×** | 512 elements | 2,875.0 | 2,700.0 | 1.06× faster |
| tan | 1,024 elements | 3,839.8 | 3,596.9 | 1.07× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,546.1 | 12,655.9 | 1.07× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,403.7 | 2,245.5 | 1.07× faster |
| sin | 1,024 elements | 4,423.5 | 4,112.2 | 1.08× faster |
| Array method: reshape | 1,024 elements | 146.5 | 134.7 | 1.09× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,967.2 | 12,824.6 | 1.09× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 718.3 | 657.7 | 1.09× faster |
| cos | 1,024 elements | 2,926.4 | 2,675.3 | 1.09× faster |
| Array method: transpose | 3 elements | 179.0 | 161.2 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.5 | 84.0 | 1.11× faster |
| Array method: tolist | 3 elements | 106.9 | 95.6 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 95.5 | 85.3 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,899.2 | 45,435.8 | 1.12× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,967.1 | 7,996.1 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,808.1 | 5,113.9 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,705.0 | 49,634.2 | 1.14× faster |
| Array method: transpose | 1,024 elements | 172.3 | 150.7 | 1.14× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 488.7 | 425.5 | 1.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 7,200.1 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.2 | 140.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,629.5 | 10,033.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 226.1 | 194.5 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,920.3 | 11,887.5 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,200.1 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 118.5 | 100.0 | 1.19× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,181.2 | 5,200.0 | 1.19× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,719.1 | 4,666.9 | 1.23× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,620.8 | 6,970.8 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,608.6 | 6,864.2 | 1.25× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 362.5 | 286.3 | 1.27× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,028,981.0 | 812,576.7 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,397.0 | 1,094.7 | 1.28× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,884.7 | 20,208.8 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,787.0 | 39,969.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 98.9 | 76.2 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,850.0 | 1.30× faster |
| Array method: ravel | 3 elements | 99.0 | 76.1 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,535.2 | 1,178.8 | 1.30× faster |
| Array method: reshape | 3 elements | 146.7 | 112.6 | 1.30× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 873.8 | 667.8 | 1.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,800.1 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,957.2 | 4,551.3 | 1.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,950.0 | 1.31× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,777.7 | 2,117.1 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 314.5 | 239.5 | 1.31× faster |
| minimum | 512 × 1, float64 | 481.3 | 366.2 | 1.31× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 872.5 | 660.5 | 1.32× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.3 | 217.3 | 1.33× faster |
| isclose | 128 × 128, strided float64, broadcast column | 54,811.7 | 41,251.3 | 1.33× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 15,710.0 | 11,818.3 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 318.2 | 238.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 107.5 | 80.0 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.1 | 6,800.1 | 1.35× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,925.0 | 35,385.7 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,283.0 | 4,624.0 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 730.2 | 537.3 | 1.36× faster |
| allclose | 128 × 128, strided float64, broadcast column | 55,696.3 | 40,813.5 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,391.5 | 1,016.3 | 1.37× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 319.5 | 230.0 | 1.39× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,434.5 | 19,738.5 | 1.39× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,073.8 | 6,524.9 | 1.39× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 319.7 | 229.0 | 1.40× faster |
| float64 | scalar 3 | 117.3 | 83.5 | 1.40× faster |
| float64 | scalar 1,024 | 118.3 | 83.5 | 1.42× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 212,584.7 | 149,971.2 | 1.42× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 267.7 | 187.5 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,700.0 | 1.44× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 8,599.9 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 268.0 | 185.7 | 1.44× faster |
| Arguments: astype copy | 512 × 3, float64 | 130.0 | 90.0 | 1.44× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 283.8 | 195.0 | 1.46× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,930.9 | 1,324.6 | 1.46× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.0 | 204.3 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.5 | 227.2 | 1.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,799.9 | 1.47× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,673.8 | 11,970.7 | 1.48× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 510,886.5 | 339,795.8 | 1.50× faster |
| negative | 1,024 elements | 463.1 | 306.9 | 1.51× faster |
| integer add | 1,024 elements, int64 | 482.1 | 319.3 | 1.51× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.5 | 233.8 | 1.51× faster |
| zeros | 1,024 elements | 250.8 | 165.4 | 1.52× faster |
| iterable | 3 elements | 121.8 | 80.0 | 1.52× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.0 | 168.0 | 1.52× faster |
| iterable | 1,024 elements | 122.0 | 80.0 | 1.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 7,999.9 | 1.53× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 395.5 | 254.5 | 1.55× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,885.4 | 5,701.8 | 1.56× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,744.8 | 5,584.8 | 1.57× faster |
| nvarray | 1,024 elements | 246.2 | 156.7 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,900.7 | 16,426.5 | 1.58× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,915.4 | 5,631.9 | 1.58× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 300.8 | 188.5 | 1.60× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,752.4 | 5,484.2 | 1.60× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,042.5 | 10,027.8 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| zeros | 3 elements | 135.2 | 84.5 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.2 | 212.5 | 1.62× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,934.0 | 1,190.6 | 1.62× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,034.0 | 1,251.2 | 1.63× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,932.4 | 1,187.5 | 1.63× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,041.4 | 1,250.4 | 1.63× faster |
| integer operator.add | 1,024 elements, int64 | 494.7 | 303.0 | 1.63× faster |
| frombuffer.writable | 3 elements | 170.7 | 104.5 | 1.63× faster |
| nvarray | 3 elements | 135.2 | 82.0 | 1.65× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,567.3 | 3,365.3 | 1.65× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,635.3 | 984.7 | 1.66× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 281.5 | 169.5 | 1.66× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,077.3 | 1,250.0 | 1.66× faster |
| sin out **Below 2.0×** | 8 elements | 300.0 | 180.0 | 1.67× faster |
| empty | 3 elements | 141.2 | 84.7 | 1.67× faster |
| sqrt | 1,024 elements | 688.1 | 410.1 | 1.68× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 336.5 | 200.5 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 173.0 | 102.7 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.3 | 191.3 | 1.68× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 400.8 | 237.7 | 1.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,700.0 | 1.69× faster |
| abs | 1,024 elements | 447.7 | 264.5 | 1.69× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 285.7 | 167.8 | 1.70× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,200.1 | 1.71× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,590.5 | 5,024.5 | 1.71× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,727.5 | 5,103.5 | 1.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,299.9 | 1.71× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 280.0 | 1.71× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,371.5 | 1,379.7 | 1.72× faster |
| frombuffer | 3 elements | 173.7 | 101.0 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,700.1 | 1.72× faster |
| frombuffer | 1,024 elements | 171.7 | 99.5 | 1.73× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 9,066.7 | 5,223.1 | 1.74× faster |
| absolute | 1,024 elements | 460.7 | 264.6 | 1.74× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,796.0 | 2,177.8 | 1.74× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,858.3 | 5,081.4 | 1.74× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 523.2 | 299.0 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,631.4 | 4,931.2 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 692.2 | 395.3 | 1.75× faster |
| size | 1,024 elements | 195.8 | 111.7 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 524.0 | 298.9 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 523.2 | 298.0 | 1.76× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.8 | 181.3 | 1.76× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,814.5 | 3,303.6 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,030.2 | 1,716.0 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,261.5 | 5,242.0 | 1.77× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,149.6 | 3,461.5 | 1.78× faster |
| 2D vector component-wise division | pre-existing rows | 274.7 | 154.6 | 1.78× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,218.0 | 5,173.8 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,311.8 | 736.0 | 1.78× faster |
| arcsinh | 3 elements | 299.7 | 168.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,018.4 | 570.7 | 1.78× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,627.7 | 1,471.5 | 1.79× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 580.0 | 323.0 | 1.80× faster |
| integer floor divide | 3 elements, int64 | 274.6 | 152.9 | 1.80× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 11,300.0 | 1.80× faster |
| arctan | 3 elements | 288.8 | 160.7 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| multiply | 1,024 elements | 513.9 | 285.5 | 1.80× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 257.2 | 142.8 | 1.80× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 762.9 | 423.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,079.5 | 598.3 | 1.80× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 310,979.7 | 171,985.0 | 1.81× faster |
| sinh | 3 elements | 295.0 | 163.0 | 1.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,850.0 | 7,650.0 | 1.81× faster |
| Column-major output: square | 16 × 8, float64, transposed | 369.3 | 203.5 | 1.81× faster |
| empty | 1,024 elements | 166.6 | 91.8 | 1.81× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 935.0 | 515.0 | 1.82× faster |
| arcsin | 3 elements | 290.2 | 159.5 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.7 | 162.5 | 1.82× faster |
| size | 3 elements | 196.8 | 108.0 | 1.82× faster |
| log1p | 3 elements | 292.5 | 160.3 | 1.82× faster |
| isnan | 1,024 elements | 455.0 | 249.2 | 1.83× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 400.5 | 219.0 | 1.83× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,201.1 | 3,377.1 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 645.2 | 350.8 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.2 | 161.3 | 1.84× faster |
| copysign | 1,024 elements | 730.2 | 395.5 | 1.85× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,220.7 | 1,201.6 | 1.85× faster |
| Column-major output: add | 16 × 8, float64, transposed | 375.2 | 202.5 | 1.85× faster |
| Array method: prod | 1,024 elements | 1,734.8 | 935.2 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 710.2 | 382.8 | 1.86× faster |
| add | 1,024 elements | 542.2 | 292.2 | 1.86× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 834.0 | 449.2 | 1.86× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| expm1 | 3 elements | 290.0 | 156.0 | 1.86× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 321.3 | 172.8 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,874.5 | 2,076.6 | 1.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,200.1 | 7,599.9 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,255.3 | 4,952.7 | 1.87× faster |
| exp | 3 elements | 286.0 | 153.0 | 1.87× faster |
| integer mod | 3 elements, int64 | 285.5 | 152.7 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 722.3 | 385.9 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 306.8 | 163.8 | 1.87× faster |
| subtract | 1,024 elements | 513.8 | 274.2 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 317.7 | 169.3 | 1.88× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,756.3 | 5,730.6 | 1.88× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 400.0 | 213.0 | 1.88× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,070.1 | 3,231.8 | 1.88× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 4,019.5 | 2,139.2 | 1.88× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 400.5 | 212.8 | 1.88× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 763.3 | 404.7 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,011.7 | 535.9 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 803.1 | 425.4 | 1.89× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.8 | 171.5 | 1.89× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 855.3 | 453.0 | 1.89× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 403.3 | 213.5 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 899.9 | 1.89× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 771.1 | 407.8 | 1.89× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 406.2 | 214.8 | 1.89× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,630.0 | 860.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 742.2 | 391.4 | 1.90× faster |
| log2 | 3 elements | 285.5 | 150.5 | 1.90× faster |
| log10 | 3 elements | 294.7 | 155.0 | 1.90× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,239.8 | 4,858.6 | 1.90× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 810.9 | 426.2 | 1.90× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 372.7 | 195.8 | 1.90× faster |
| divmod | 1,024 elements | 8,313.9 | 4,361.4 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 810.2 | 425.0 | 1.91× faster |
| isscalar | 3 elements | 438.5 | 229.5 | 1.91× faster |
| arctan2 | 3 elements | 295.8 | 154.8 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,226.6 | 1,161.7 | 1.92× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,611.3 | 7,614.8 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 885.9 | 459.8 | 1.93× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,222.7 | 1,152.7 | 1.93× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 332.5 | 172.3 | 1.93× faster |
| integer remainder | 3 elements, int64 | 278.3 | 144.1 | 1.93× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 777.0 | 402.3 | 1.93× faster |
| isscalar | 1,024 elements | 438.3 | 226.7 | 1.93× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,046.1 | 1,057.8 | 1.93× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,082.6 | 4,691.2 | 1.94× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,239.4 | 3,218.2 | 1.94× faster |
| log | 3 elements | 287.0 | 148.0 | 1.94× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 368.2 | 189.7 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,083.0 | 557.5 | 1.94× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 776.3 | 399.5 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 775.8 | 399.2 | 1.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 683.6 | 351.6 | 1.94× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,477.8 | 1,274.4 | 1.94× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 778.0 | 400.0 | 1.95× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 778.3 | 400.0 | 1.95× faster |
| square | 3 elements | 283.7 | 145.8 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 212.5 | 109.2 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,343.8 | 1,203.9 | 1.95× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 781.2 | 401.0 | 1.95× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 844.9 | 433.6 | 1.95× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 401.8 | 206.0 | 1.95× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,223.0 | 1,139.5 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,459.3 | 747.7 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 845.3 | 432.4 | 1.95× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 401.5 | 205.3 | 1.96× faster |
| Array method: astype | 3 elements | 221.5 | 113.2 | 1.96× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,972.3 | 4,582.1 | 1.96× faster |
| isinf | 1,024 elements | 459.5 | 234.5 | 1.96× faster |
| minimum | 1,024 elements | 501.2 | 255.6 | 1.96× faster |
| Array method: copy | 3 elements | 172.7 | 87.8 | 1.97× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 787.2 | 400.0 | 1.97× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,564.5 | 794.5 | 1.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 10,300.0 | 1.97× faster |
| full | 1,024 elements | 760.2 | 385.0 | 1.97× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 911.8 | 461.5 | 1.98× faster |
| ones | 1,024 elements | 824.0 | 415.9 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,085.5 | 1,052.3 | 1.98× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.0 | 174.5 | 1.98× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 373,267.7 | 188,122.0 | 1.98× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,313.8 | 4,690.4 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 741.8 | 373.4 | 1.99× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 791.4 | 397.7 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 886.7 | 444.5 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 757.8 | 379.7 | 2.00× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 384.8 | 192.8 | 2.00× faster |
| operator.divmod | 3 elements | 589.4 | 295.1 | 2.00× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,997.7 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.0 | 141.5 | 2.00× faster |
| Array method: flatten | 3 elements | 173.0 | 86.3 | 2.00× faster |
| empty like | 3 elements | 244.2 | 121.8 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,381.2 | 1,186.7 | 2.01× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 974.3 | 485.5 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,744.9 | 1,367.2 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 723.8 | 360.2 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.8 | 1,189.1 | 2.01× faster |
| square | 1,024 elements | 463.5 | 230.5 | 2.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.9 | 1,187.5 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,386.7 | 1,186.7 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.4 | 1,185.5 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.6 | 1,188.3 | 2.01× faster |
| rad2deg | 3 elements | 246.1 | 122.1 | 2.02× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,375.7 | 2,664.0 | 2.02× faster |
| Array method: flatten | 1,024 elements | 361.0 | 178.8 | 2.02× faster |
| integer operator.power | 3 elements, int64 | 315.5 | 155.9 | 2.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 737.1 | 364.1 | 2.02× faster |
| squared length | 128 values, packed bool | 221.3 | 109.2 | 2.03× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,679.9 | 4,282.0 | 2.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 390.0 | 192.3 | 2.03× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 799.3 | 393.8 | 2.03× faster |
| divide | 1,024 elements | 517.9 | 254.6 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,297.7 | 1,128.9 | 2.04× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 403.3 | 198.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,785.2 | 1,366.4 | 2.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 786.7 | 385.9 | 2.04× faster |
| Column-major output: add | 16 × 8, int64, transposed | 404.3 | 198.0 | 2.04× faster |
| right shift | 1,024 elements | 538.8 | 263.6 | 2.04× faster |
| tan | 3 elements | 253.1 | 123.6 | 2.05× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 4,198.2 | 2,046.9 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 714.8 | 348.4 | 2.05× faster |
| ndim | 1,024 elements | 170.3 | 83.0 | 2.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 713.7 | 347.3 | 2.05× faster |
| maximum | 1,024 elements | 536.4 | 260.6 | 2.06× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,798.6 | 4,267.8 | 2.06× faster |
| Arguments: empty like shape | 512 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,077.7 | 7,792.2 | 2.06× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 357.0 | 173.0 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,441.0 | 1,182.0 | 2.07× faster |
| Output reuse: copysign | 512 × 3, float64 | 981.2 | 475.0 | 2.07× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,376.6 | 2,602.2 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 450.0 | 2.07× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.6 | 403.1 | 2.07× faster |
| arccos | 3 elements | 252.4 | 121.9 | 2.07× faster |
| ndim | 3 elements | 171.3 | 82.7 | 2.07× faster |
| fmin | 1,024 elements | 548.8 | 264.7 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 5,400.0 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 718.4 | 346.1 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,200.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.1 | 5,199.9 | 2.08× faster |
| Array method: copy | 1,024 elements | 365.1 | 175.7 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,600.0 | 5,100.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| degrees | 3 elements | 241.4 | 115.9 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.1 | 4,799.9 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 273.5 | 131.2 | 2.08× faster |
| isfinite | 3 elements | 284.2 | 136.3 | 2.09× faster |
| logical and | 3 elements | 271.6 | 130.1 | 2.09× faster |
| Output reuse: invert | 512 × 3, int64 | 436.0 | 208.8 | 2.09× faster |
| Output reuse: signbit | 512 × 3, float64 | 350.0 | 167.5 | 2.09× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 391.8 | 187.5 | 2.09× faster |
| sin | 3 elements | 263.8 | 126.2 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,020.7 | 966.3 | 2.09× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,516.5 | 5,977.8 | 2.09× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 351.3 | 167.5 | 2.10× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,096.6 | 4,331.7 | 2.10× faster |
| fmax | 1,024 elements | 550.7 | 262.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,900.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,044.9 | 971.9 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 708.6 | 336.7 | 2.10× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 363.5 | 172.7 | 2.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,914.5 | 909.0 | 2.11× faster |
| cos | 3 elements | 247.5 | 117.5 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 720.3 | 341.8 | 2.11× faster |
| left shift | 1,024 elements | 511.8 | 242.7 | 2.11× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 4,271.7 | 2,023.7 | 2.11× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 364.2 | 172.5 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,098.4 | 993.8 | 2.11× faster |
| Column-major output: less | 16 × 8, float64, transposed | 366.0 | 173.3 | 2.11× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 386.0 | 182.5 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.5 | 1,230.1 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,487.9 | 1,174.6 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 5,000.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 357.8 | 168.7 | 2.12× faster |
| operator.left shift | 1,024 elements | 528.7 | 249.1 | 2.12× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 348.0 | 163.8 | 2.12× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 388.8 | 183.0 | 2.12× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,171.4 | 2,431.0 | 2.13× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 384.5 | 180.7 | 2.13× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 374.5 | 176.0 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 539.8 | 253.5 | 2.13× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,960.0 | 7,494.8 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,128.0 | 7,572.0 | 2.13× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 347.2 | 163.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 587.5 | 275.5 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 840.2 | 393.7 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 16,402.0 | 7,685.5 | 2.13× faster |
| nanmax | 1,024 elements, finite/NaN | 1,939.7 | 908.7 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 16,657.5 | 7,800.8 | 2.14× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.7 | 171.5 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 894.1 | 418.0 | 2.14× faster |
| signbit | 3 elements | 281.3 | 131.5 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 550.8 | 257.4 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,999.9 | 1,400.0 | 2.14× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 368.2 | 171.7 | 2.14× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 291.5 | 135.5 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 585.2 | 271.9 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,628.9 | 1,221.1 | 2.15× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 9,022.6 | 4,189.2 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| true divide | 1,024 elements | 549.6 | 255.1 | 2.15× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 382.8 | 177.5 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 706.3 | 327.3 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,647.3 | 1,226.6 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 364.1 | 168.7 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 792.2 | 366.8 | 2.16× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 365.0 | 169.0 | 2.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,225.0 | 1,030.0 | 2.16× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,228.1 | 1,957.0 | 2.16× faster |
| radians | 3 elements | 243.3 | 112.6 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 737.9 | 341.4 | 2.16× faster |
| isinf | 3 elements | 289.3 | 133.8 | 2.16× faster |
| deg2rad | 3 elements | 244.0 | 112.8 | 2.16× faster |
| isnan | 3 elements | 287.7 | 133.0 | 2.16× faster |
| hypot | 3 elements | 282.6 | 130.5 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 580.5 | 268.0 | 2.17× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,319.2 | 5,225.5 | 2.17× faster |
| fromiter | 3 elements | 407.5 | 188.0 | 2.17× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 392.8 | 181.0 | 2.17× faster |
| operator.floordiv | 3 elements | 280.4 | 129.1 | 2.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 225.0 | 103.5 | 2.17× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 17,273.5 | 7,944.3 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,121.9 | 1,435.2 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 375.5 | 172.5 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 746.9 | 343.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,500.0 | 2.18× faster |
| operator.right shift | 1,024 elements | 548.1 | 251.6 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 393.0 | 180.3 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 393.7 | 180.3 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 751.2 | 343.7 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 949.0 | 434.2 | 2.19× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 364.0 | 166.5 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,523.4 | 1,153.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 746.9 | 341.4 | 2.19× faster |
| full like | 1,024 elements | 934.8 | 427.0 | 2.19× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 392.5 | 179.2 | 2.19× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 375.0 | 171.2 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,937.9 | 883.6 | 2.19× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 591.5 | 269.5 | 2.19× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 782.8 | 355.5 | 2.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.2 | 374.7 | 2.20× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 587.2 | 266.5 | 2.20× faster |
| bitwise and | 1,024 elements | 494.8 | 224.5 | 2.20× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 585.0 | 2.21× faster |
| linspace: dtype=float64 | 512 samples | 3,440.0 | 1,560.0 | 2.21× faster |
| power | 3 elements | 296.8 | 134.5 | 2.21× faster |
| array | 3 elements | 241.2 | 109.2 | 2.21× faster |
| integer absolute | 1,024 elements, int64 | 441.6 | 199.9 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 765.6 | 346.5 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,517.2 | 1,139.1 | 2.21× faster |
| Arguments: interp period | 512 elements | 11,160.0 | 5,050.0 | 2.21× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 59,405.8 | 26,868.3 | 2.21× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 361.7 | 163.5 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 396.5 | 179.2 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,526.2 | 1,141.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: fmax | 512 × 3, float64 | 837.7 | 378.3 | 2.21× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 277.5 | 125.3 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.4 | 1,142.2 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 784.0 | 353.1 | 2.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 770.3 | 346.9 | 2.22× faster |
| Array method: min | 1,024 elements | 521.4 | 234.6 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 400.0 | 2.23× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 291.5 | 131.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,182.4 | 980.5 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 709.4 | 318.7 | 2.23× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 283.5 | 127.3 | 2.23× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 317.0 | 142.3 | 2.23× faster |
| integer subtract | 1,024 elements, int64 | 479.3 | 215.1 | 2.23× faster |
| fmin.different | 1,024 elements | 530.0 | 237.8 | 2.23× faster |
| where(condition): 1d | 8 elements | 290.0 | 130.0 | 2.23× faster |
| rint | 1,024 elements | 458.0 | 205.2 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 711.7 | 318.7 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 380.9 | 170.3 | 2.24× faster |
| Arguments: astype dtype | 8 × 3, float64 | 236.0 | 105.5 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 785.2 | 350.8 | 2.24× faster |
| pow | 3 elements | 287.0 | 128.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 760.5 | 339.1 | 2.24× faster |
| round.decimals | 3 elements | 1,639.5 | 730.3 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| bitwise or | 1,024 elements | 495.0 | 219.7 | 2.25× faster |
| copysign | 3 elements | 303.5 | 134.7 | 2.25× faster |
| around.decimals | 3 elements | 1,627.2 | 722.0 | 2.25× faster |
| maximum | 3 elements | 272.5 | 120.9 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 737.9 | 327.3 | 2.25× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 390.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,638.7 | 1,168.7 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 709.4 | 314.1 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,350.0 | 2.26× faster |
| result type | 3 elements | 160.6 | 71.0 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.8 | 1,039.1 | 2.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 314.8 | 139.0 | 2.26× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,164.0 | 2,720.2 | 2.27× faster |
| integer negative | 3 elements, int64 | 240.9 | 106.3 | 2.27× faster |
| concatenate | 3 elements | 456.2 | 201.3 | 2.27× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 563.3 | 248.4 | 2.27× faster |
| shape | 3 elements | 187.5 | 82.5 | 2.27× faster |
| shape | 1,024 elements | 188.8 | 83.0 | 2.27× faster |
| trunc | 1,024 elements | 465.8 | 204.5 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 708.2 | 310.9 | 2.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 703.1 | 308.6 | 2.28× faster |
| Arguments: fromiter count | 8 Python integers | 501.0 | 219.7 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 757.4 | 332.0 | 2.28× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,069.7 | 468.3 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 721.9 | 315.6 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,110.2 | 1,359.4 | 2.29× faster |
| ones like | 1,024 elements | 1,074.5 | 469.2 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,710.5 | 1,182.4 | 2.29× faster |
| rint | 3 elements | 285.0 | 124.3 | 2.29× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,950.0 | 850.0 | 2.29× faster |
| where(condition): 2d | 512 × 2 | 4,250.0 | 1,850.0 | 2.30× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,010.3 | 1,309.5 | 2.30× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 577.8 | 251.3 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,725.0 | 6,834.8 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,646.9 | 1,150.4 | 2.30× faster |
| fmin | 3 elements | 310.3 | 134.8 | 2.30× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 6,840.0 | 2.30× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 385,555.0 | 167,192.3 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 566.0 | 245.3 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 561.7 | 243.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.8 | 1,168.0 | 2.31× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,995.0 | 7,348.5 | 2.31× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,741.8 | 6,373.7 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 241.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.1 | 1,233.2 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 585.2 | 252.7 | 2.32× faster |
| trunc | 3 elements | 286.2 | 123.5 | 2.32× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 470.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,718.0 | 1,171.9 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,161.3 | 931.3 | 2.32× faster |
| transpose | 1 × 3 | 292.7 | 126.0 | 2.32× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 632.8 | 272.3 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 240.6 | 2.33× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,566.7 | 1,103.1 | 2.33× faster |
| Arguments: transpose axes | 8 × 3, float64 | 352.7 | 151.5 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,718.7 | 1,167.2 | 2.33× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 563.5 | 241.8 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,049.9 | 450.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 718.4 | 307.8 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,357.0 | 1,008.6 | 2.34× faster |
| outer | 1,024 elements | 7,297.0 | 3,120.2 | 2.34× faster |
| Output reuse: radians | 8 × 3, float64 | 228.7 | 97.7 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,982.4 | 846.5 | 2.34× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 415.0 | 177.2 | 2.34× faster |
| Array method: max | 1,024 elements | 538.6 | 229.9 | 2.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 677.7 | 289.2 | 2.34× faster |
| integer maximum | 3 elements, int64 | 273.7 | 116.7 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,673.8 | 1,139.1 | 2.35× faster |
| transpose | 16 × 64 | 294.0 | 125.2 | 2.35× faster |
| bitwise xor | 1,024 elements | 500.9 | 213.3 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 561.7 | 239.1 | 2.35× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 200.0 | 2.35× faster |
| reshape | 1,024 elements | 487.8 | 207.5 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 633.6 | 269.5 | 2.35× faster |
| floor | 1,024 elements | 431.8 | 183.6 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 603.1 | 256.3 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 445.0 | 189.1 | 2.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,359.4 | 1,000.8 | 2.36× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 592.0 | 251.0 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 237.5 | 2.36× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.4 | 212.5 | 2.36× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 358.3 | 151.8 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.3 | 269.5 | 2.36× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 306.0 | 129.5 | 2.36× faster |
| isfinite | 1,024 elements | 460.2 | 194.7 | 2.36× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 428,585.8 | 181,285.8 | 2.36× faster |
| signbit | 1,024 elements | 448.7 | 189.7 | 2.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 217.2 | 91.8 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,500.8 | 1,478.2 | 2.37× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,532.5 | 6,136.2 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 564.5 | 238.3 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.1 | 271.9 | 2.37× faster |
| invert | 3 elements | 250.7 | 105.8 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.4 | 256.3 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 506.5 | 213.7 | 2.37× faster |
| integer multiply | 1,024 elements, int64 | 782.1 | 329.9 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 258.6 | 2.37× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,648.0 | 7,014.8 | 2.37× faster |
| Array protocol: unpickle | 3 int64 elements | 2,050.3 | 863.7 | 2.37× faster |
| integer absolute | 3 elements, int64 | 244.8 | 103.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 561.0 | 236.0 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 449.9 | 189.2 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 557.4 | 234.4 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 457.3 | 192.3 | 2.38× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| integer minimum | 3 elements, int64 | 264.5 | 111.1 | 2.38× faster |
| operator.xor | 1,024 elements | 508.2 | 212.8 | 2.39× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,493.3 | 2,299.7 | 2.39× faster |
| integer abs | 3 elements, int64 | 243.9 | 102.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| count nonzero | 3 elements | 236.8 | 99.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 2,800.0 | 2.39× faster |
| round.decimals | 1,024 elements | 2,292.0 | 957.0 | 2.39× faster |
| result type | 1,024 elements | 161.7 | 67.5 | 2.40× faster |
| empty like | 1,024 elements | 270.7 | 113.0 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 455.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 230.5 | 2.40× faster |
| bitwise invert | 3 elements | 253.6 | 105.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 519.0 | 216.5 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 438.9 | 183.0 | 2.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,519.7 | 5,218.2 | 2.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 750.4 | 312.5 | 2.40× faster |
| integer greater | 1,024 elements, int64 | 460.7 | 191.7 | 2.40× faster |
| integer positive | 3 elements, int64 | 244.9 | 101.9 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 907.8 | 377.7 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 296.2 | 123.2 | 2.40× faster |
| Output reuse: vecdot | 8 × 3, float64 | 540.5 | 224.7 | 2.41× faster |
| integer equal | 1,024 elements, int64 | 462.1 | 192.1 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 598.0 | 248.4 | 2.41× faster |
| Output reuse: add | 512 × 3, float64 | 602.0 | 249.7 | 2.41× faster |
| negative | 3 elements | 248.1 | 102.9 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 2,300.0 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.3 | 230.5 | 2.41× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 621.5 | 257.5 | 2.41× faster |
| clip | 64 × 64, int64, broadcast array bounds | 9,038.2 | 3,744.2 | 2.41× faster |
| linspace: retstep=True | 512 samples | 3,175.0 | 1,315.0 | 2.41× faster |
| minimum | 3 elements | 284.7 | 117.9 | 2.41× faster |
| sqrt | 3 elements | 253.8 | 105.1 | 2.41× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,709.2 | 3,605.0 | 2.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 575.8 | 238.3 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 591.0 | 244.5 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.0 | 241.4 | 2.42× faster |
| bitwise invert | 1,024 elements | 457.8 | 189.2 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 6,490.0 | 2.42× faster |
| prod | 1,024 elements | 2,166.0 | 893.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 562.9 | 232.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.9 | 266.4 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 231.2 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.8 | 240.6 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 551.8 | 227.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,515.5 | 623.3 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 544.7 | 224.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,178.1 | 895.7 | 2.43× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.8 | 203.8 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 555.7 | 228.2 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 587.9 | 241.4 | 2.44× faster |
| around.decimals | 1,024 elements | 2,295.5 | 942.5 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 607.4 | 249.2 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 520.0 | 213.3 | 2.44× faster |
| frombuffer.offset | 3 elements | 345.5 | 141.7 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 527.0 | 216.0 | 2.44× faster |
| where | 1,024 elements | 1,146.5 | 469.8 | 2.44× faster |
| invert | 1,024 elements | 448.9 | 183.9 | 2.44× faster |
| Output reuse: isfinite | 8 × 3, float64 | 216.8 | 88.8 | 2.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,005.0 | 6,550.0 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,009.2 | 1,640.5 | 2.44× faster |
| bitwise not | 1,024 elements | 449.5 | 183.9 | 2.44× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 229.7 | 2.45× faster |
| Output reuse: sqrt | 8 × 3, float64 | 206.2 | 84.3 | 2.45× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 590.6 | 241.4 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 713.7 | 291.4 | 2.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 338.0 | 138.0 | 2.45× faster |
| ceil | 1,024 elements | 444.1 | 181.2 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 442.7 | 180.6 | 2.45× faster |
| integer less equal | 1,024 elements, int64 | 461.9 | 188.4 | 2.45× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 228.1 | 2.45× faster |
| Array protocol: pickle | 3 int64 elements | 3,209.8 | 1,308.3 | 2.45× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 525.4 | 214.1 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 702.7 | 285.9 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 743.8 | 302.3 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,249.9 | 6,600.1 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,530.3 | 621.0 | 2.46× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,824.5 | 12,497.2 | 2.47× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 563.7 | 228.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 2,350.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,549.9 | 6,299.9 | 2.47× faster |
| fmax | 3 elements | 316.8 | 128.3 | 2.47× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,018.0 | 1,626.8 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 765.6 | 309.8 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 654.7 | 264.8 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 592.2 | 239.1 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 228.9 | 2.48× faster |
| bincount | 3 elements | 305.0 | 123.0 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 225.8 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,500.0 | 6,650.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,400.0 | 6,600.1 | 2.48× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,595.3 | 7,073.9 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,839.5 | 1,141.4 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.3 | 232.0 | 2.49× faster |
| integer not equal | 1,024 elements, int64 | 484.5 | 194.7 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,995.3 | 1,203.1 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,990.2 | 1,200.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,099.9 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,996.1 | 1,201.2 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 549.5 | 219.7 | 2.50× faster |
| unravel index | 3 elements | 534.0 | 213.5 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,849.6 | 1,139.1 | 2.50× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,789.5 | 6,300.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 728.9 | 290.6 | 2.51× faster |
| Output reuse: signbit | 8 × 3, float64 | 210.7 | 84.0 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,960.2 | 1,180.1 | 2.51× faster |
| sign | 3 elements | 251.9 | 100.3 | 2.51× faster |
| mod | 1,024 elements | 7,480.6 | 2,977.0 | 2.51× faster |
| logical xor | 3 elements | 280.2 | 111.5 | 2.51× faster |
| fabs | 3 elements | 284.7 | 113.2 | 2.52× faster |
| positive | 3 elements | 245.5 | 97.6 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 6,400.0 | 2.52× faster |
| integer operator.multiply | 1,024 elements, int64 | 800.6 | 318.2 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,960.0 | 778.4 | 2.52× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,670.8 | 3,441.3 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 6,350.0 | 2.52× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,804.8 | 3,494.3 | 2.52× faster |
| arange | 1,024 elements | 476.3 | 188.8 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 587.5 | 232.8 | 2.52× faster |
| bitwise not | 3 elements | 266.3 | 105.5 | 2.52× faster |
| integer operator.equal | 1,024 elements, int64 | 478.0 | 189.3 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,941.4 | 1,164.8 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,948.8 | 1,167.6 | 2.53× faster |
| logical not | 3 elements | 247.9 | 98.1 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 789.8 | 312.5 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,925.4 | 761.7 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 590.6 | 233.6 | 2.53× faster |
| integer greater equal | 1,024 elements, int64 | 462.7 | 182.9 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 565.6 | 223.4 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 548.0 | 216.4 | 2.53× faster |
| Arguments: tobytes order | 8 × 3, float64 | 251.0 | 99.0 | 2.54× faster |
| frombuffer.offset | 1,024 elements | 348.8 | 137.5 | 2.54× faster |
| Output reuse: sign | 8 × 3, float64 | 222.0 | 87.5 | 2.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,360.0 | 930.0 | 2.54× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 28,147.3 | 11,089.8 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,600.1 | 2,600.0 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.7 | 243.4 | 2.54× faster |
| add | 3 elements | 266.3 | 104.7 | 2.54× faster |
| Output reuse: isnan | 8 × 3, float64 | 216.2 | 85.0 | 2.54× faster |
| Output reuse: isinf | 8 × 3, float64 | 217.0 | 85.3 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 529.5 | 208.0 | 2.55× faster |
| linspace: dtype=bool | 512 samples | 3,870.0 | 1,520.0 | 2.55× faster |
| isclose | 1,024 elements | 10,938.3 | 4,294.0 | 2.55× faster |
| 3D vector absolute value | pre-existing rows | 251.7 | 98.8 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.0 | 4,200.0 | 2.55× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,230.2 | 47,910.5 | 2.55× faster |
| bool | scalar 3 | 206.8 | 81.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,527.7 | 989.8 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| logical or | 3 elements | 275.3 | 107.7 | 2.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.0 | 237.0 | 2.56× faster |
| absolute | 3 elements | 252.9 | 98.9 | 2.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 605.3 | 236.5 | 2.56× faster |
| reshape | 3 elements | 490.0 | 191.3 | 2.56× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,470.5 | 964.3 | 2.56× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,100.0 | 1,210.0 | 2.56× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 845.5 | 330.0 | 2.56× faster |
| bool | scalar 1,024 | 196.8 | 76.8 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 644.9 | 251.6 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 214.8 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,200.1 | 4,750.0 | 2.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,303.9 | 896.9 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 610.5 | 237.5 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| true divide | 3 elements | 260.8 | 101.4 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 721.9 | 280.5 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 659.8 | 256.3 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 615.6 | 239.1 | 2.57× faster |
| 2D vector absolute value | pre-existing rows | 251.9 | 97.7 | 2.58× faster |
| floor divide | 3 elements | 287.9 | 111.5 | 2.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,170.7 | 1,225.8 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 647.7 | 250.4 | 2.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 636.7 | 246.1 | 2.59× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 123,982.8 | 47,908.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 535.8 | 207.0 | 2.59× faster |
| abs | 3 elements | 255.8 | 98.8 | 2.59× faster |
| Output reuse: floor | 8 × 3, float64 | 212.5 | 82.0 | 2.59× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 617.6 | 238.3 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 1,957.2 | 755.0 | 2.59× faster |
| column stack | 1,024 elements | 2,390.0 | 921.5 | 2.59× faster |
| integer floor divide | 1,024 elements, int64 | 1,417.8 | 546.4 | 2.59× faster |
| normalize | 1,024 elements | 2,061.9 | 794.6 | 2.59× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.0 | 253.1 | 2.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 564.8 | 217.5 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 619.5 | 238.3 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.1 | 4,000.0 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,151.6 | 827.3 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,832.0 | 703.5 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,791.0 | 687.5 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.4 | 253.1 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,250.0 | 4,700.0 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 651.6 | 250.0 | 2.61× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 608.5 | 233.3 | 2.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.7 | 96.7 | 2.61× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,118.0 | 810.3 | 2.61× faster |
| Output reuse: abs | 8 × 3, float64 | 215.5 | 82.3 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,500.0 | 6,300.0 | 2.62× faster |
| remainder | 1,024 elements | 7,904.3 | 3,017.6 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.0 | 235.9 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 704.3 | 268.8 | 2.62× faster |
| floor | 3 elements | 255.6 | 97.4 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 665.2 | 253.1 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.4 | 208.6 | 2.63× faster |
| Array method: max | 3 elements | 404.3 | 153.6 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 665.6 | 252.7 | 2.63× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 756.0 | 287.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 440.0 | 2.64× faster |
| divide | 3 elements | 270.6 | 102.6 | 2.64× faster |
| Output reuse: round | 512 × 3, float64 | 810.8 | 307.3 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.0 | 268.7 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,008.6 | 1,140.2 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.0 | 237.5 | 2.64× faster |
| Output reuse: negative | 8 × 3, float64 | 216.5 | 82.0 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 236.7 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.0 | 4,500.0 | 2.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 214.1 | 2.65× faster |
| concatenate | 1,024 elements | 994.0 | 375.7 | 2.65× faster |
| Output reuse: rint | 8 × 3, float64 | 206.5 | 78.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,018.4 | 1,139.1 | 2.65× faster |
| integer less | 1,024 elements, int64 | 484.4 | 182.8 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,022.7 | 1,139.5 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,028.1 | 1,141.4 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,189.8 | 1,201.2 | 2.66× faster |
| operator.floordiv | 1,024 elements | 1,448.0 | 544.7 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 587.1 | 220.7 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 907.8 | 341.0 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 699.2 | 262.5 | 2.66× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: invert | 8 × 3, int64 | 220.0 | 82.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 899.9 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.6 | 212.5 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 594.1 | 221.9 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 211.7 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 783.2 | 292.2 | 2.68× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,428.8 | 533.0 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 257.2 | 95.9 | 2.68× faster |
| integer operator.absolute | 1,024 elements, int64 | 482.9 | 180.0 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.8 | 247.7 | 2.68× faster |
| fmin.different | 3 elements | 288.8 | 107.5 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 663.3 | 246.9 | 2.69× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 579.0 | 215.5 | 2.69× faster |
| integer operator.invert | 1,024 elements, int64 | 488.3 | 181.7 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 13,010.3 | 4,841.0 | 2.69× faster |
| Array method: all | 1,024 elements | 1,228.9 | 457.1 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 564.1 | 209.8 | 2.69× faster |
| Output reuse: positive | 8 × 3, float64 | 217.0 | 80.7 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 267.2 | 99.3 | 2.69× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,253.0 | 10,870.8 | 2.69× faster |
| sign | 1,024 elements | 968.2 | 359.7 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.1 | 2,600.0 | 2.69× faster |
| diagonal | 1 × 3 | 502.5 | 186.5 | 2.69× faster |
| unravel index | 1,024 elements | 1,920.3 | 712.3 | 2.70× faster |
| ceil | 3 elements | 244.0 | 90.5 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 471.9 | 175.0 | 2.70× faster |
| linspace: dtype=int64 | 512 samples | 4,210.0 | 1,560.0 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 472.3 | 175.0 | 2.70× faster |
| subtract | 3 elements | 279.7 | 103.6 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,463.7 | 1,282.8 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 404.0 | 149.5 | 2.70× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,154.3 | 1,166.8 | 2.70× faster |
| multiply | 3 elements | 280.2 | 103.6 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 482.0 | 178.1 | 2.71× faster |
| atleast 1d | 3 elements | 239.0 | 88.3 | 2.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,172.2 | 1,170.0 | 2.71× faster |
| Arguments: bincount weights | 8 elements | 368.8 | 136.0 | 2.71× faster |
| fliplr | 1,024 elements | 303.2 | 111.8 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,406.1 | 517.7 | 2.72× faster |
| copy | 1,024 elements | 548.5 | 201.8 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 670.2 | 246.5 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,014.8 | 740.6 | 2.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,680.0 | 985.0 | 2.72× faster |
| integer operator.greater | 1,024 elements, int64 | 463.3 | 170.0 | 2.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 489.7 | 179.6 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.1 | 2,600.0 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,427.9 | 521.9 | 2.74× faster |
| atleast 1d | 1,024 elements | 241.0 | 88.0 | 2.74× faster |
| arange | 3 elements | 290.4 | 106.0 | 2.74× faster |
| fliplr | 3 elements | 304.7 | 111.2 | 2.74× faster |
| diagonal | 32 × 32 | 514.0 | 187.5 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 675.0 | 246.1 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 555.1 | 202.3 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 656.2 | 239.1 | 2.74× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 433.8 | 157.8 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,599.9 | 2,400.0 | 2.75× faster |
| Arguments: tobytes order | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| integer operator.less | 1,024 elements, int64 | 468.6 | 170.3 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,170.3 | 788.7 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,481.7 | 538.4 | 2.75× faster |
| atleast 2d | 1,024 elements | 408.2 | 148.3 | 2.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 472.3 | 170.6 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.1 | 2,600.0 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 655.5 | 236.7 | 2.77× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 426.5 | 154.0 | 2.77× faster |
| not equal | 3 elements | 286.1 | 103.3 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,322.0 | 1,199.3 | 2.77× faster |
| Output reuse: trunc | 8 × 3, float64 | 212.0 | 76.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 697.7 | 251.6 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 663.3 | 239.1 | 2.77× faster |
| integer pow | 3 elements, int64 | 273.3 | 98.5 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 559.1 | 201.5 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.8 | 898.4 | 2.78× faster |
| integer operator.absolute | 3 elements, int64 | 265.4 | 95.3 | 2.78× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,192.8 | 3,293.7 | 2.79× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 15,859.5 | 5,678.8 | 2.79× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,773.5 | 634.8 | 2.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 212.5 | 76.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,500.0 | 2.80× faster |
| atleast 2d | 3 elements | 412.7 | 147.2 | 2.80× faster |
| integer not equal | 3 elements, int64 | 272.2 | 96.9 | 2.81× faster |
| integer equal | 3 elements, int64 | 265.6 | 94.4 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.8 | 237.5 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.5 | 235.9 | 2.82× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,425.7 | 859.3 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| diag | 32 elements | 1,065.0 | 376.5 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,750.0 | 3,800.0 | 2.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,192.5 | 3,955.8 | 2.83× faster |
| 2D vector addition | indexed row, tuple as left operand | 556.4 | 196.6 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,799.9 | 2,400.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.7 | 236.7 | 2.83× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 635.3 | 223.7 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 705.5 | 248.4 | 2.84× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 183,094.3 | 64,422.5 | 2.84× faster |
| integer subtract | 3 elements, int64 | 277.8 | 97.7 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,250.0 | 2.84× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,536.3 | 3,702.4 | 2.85× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,017.0 | 3,165.2 | 2.85× faster |
| integer multiply | 3 elements, int64 | 265.6 | 93.2 | 2.85× faster |
| Array method: min | 3 elements | 407.9 | 143.1 | 2.85× faster |
| left shift | 3 elements | 263.9 | 92.5 | 2.85× faster |
| less equal | 3 elements | 274.8 | 96.3 | 2.85× faster |
| bitwise or | 3 elements | 269.6 | 94.4 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| integer less | 3 elements, int64 | 270.1 | 94.5 | 2.86× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,140.0 | 2.86× faster |
| flip | 3 elements | 377.5 | 132.0 | 2.86× faster |
| equal | 3 elements | 288.3 | 100.8 | 2.86× faster |
| Output reuse: fmax | 8 × 3, float64 | 394.5 | 137.8 | 2.86× faster |
| bitwise xor | 3 elements | 265.3 | 92.5 | 2.87× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,932.5 | 5,553.8 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.1 | 2,300.0 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 710.9 | 247.7 | 2.87× faster |
| integer operator.positive | 3 elements, int64 | 257.0 | 89.4 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 584.3 | 203.1 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,700.0 | 5,800.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,700.0 | 5,800.0 | 2.88× faster |
| matmul | 1,024 elements | 940.8 | 326.7 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,999.9 | 5,900.0 | 2.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 700.3 | 243.0 | 2.88× faster |
| integer pow | 1,024 elements, int64 | 1,311.3 | 454.7 | 2.88× faster |
| greater | 3 elements | 291.0 | 100.9 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,499.9 | 2,600.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.1 | 2,600.0 | 2.88× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,346.0 | 1,852.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| flip | 1,024 elements | 381.2 | 131.8 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.1 | 2,350.0 | 2.89× faster |
| bitwise and | 3 elements | 268.9 | 92.9 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 712.5 | 246.1 | 2.90× faster |
| allclose | 1,024 elements | 12,283.5 | 4,242.5 | 2.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 561.9 | 193.2 | 2.91× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,745.5 | 1,974.5 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,300.0 | 5,600.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,099.9 | 1,750.0 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.2 | 233.6 | 2.92× faster |
| squeeze | 1 × 3 | 298.2 | 102.2 | 2.92× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,161.2 | 1,083.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,650.0 | 5,700.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,057.8 | 703.9 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,275.8 | 778.1 | 2.92× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 691.7 | 236.3 | 2.93× faster |
| nonzero | 3 elements | 434.8 | 148.5 | 2.93× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 396.1 | 135.2 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 280.5 | 95.7 | 2.93× faster |
| integer add | 3 elements, int64 | 278.5 | 94.9 | 2.93× faster |
| clip | 1,024 elements | 2,002.5 | 682.1 | 2.94× faster |
| less | 3 elements | 279.8 | 95.3 | 2.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 685.0 | 233.3 | 2.94× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,341.1 | 3,522.0 | 2.94× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,502.7 | 1,533.5 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 518.2 | 176.4 | 2.94× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,014.7 | 685.5 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.8 | 232.8 | 2.94× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,316.5 | 60,892.8 | 2.94× faster |
| 2D vector negation | pre-existing rows | 263.7 | 89.5 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.6 | 232.0 | 2.95× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 712.5 | 241.8 | 2.95× faster |
| column stack | 3 elements | 1,400.7 | 474.8 | 2.95× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 611.0 | 207.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,250.0 | 2.95× faster |
| int64 | scalar 3 | 233.3 | 79.0 | 2.95× faster |
| integer less equal | 3 elements, int64 | 279.1 | 94.5 | 2.95× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,332.8 | 1,804.0 | 2.96× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,345.3 | 1,469.5 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 689.0 | 233.0 | 2.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,020.3 | 682.8 | 2.96× faster |
| int64 | scalar 1,024 | 233.8 | 79.0 | 2.96× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,425.5 | 819.5 | 2.96× faster |
| linspace: endpoint=False | 512 samples | 2,990.0 | 1,010.0 | 2.96× faster |
| intp | scalar 3 | 234.2 | 79.0 | 2.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 568.8 | 191.8 | 2.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 691.0 | 232.8 | 2.97× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,891.2 | 3,668.0 | 2.97× faster |
| integer power | 1,024 elements, int64 | 1,307.7 | 440.1 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.0 | 360.0 | 2.97× faster |
| integer greater | 3 elements, int64 | 280.3 | 94.3 | 2.97× faster |
| Output reuse: divide | 8 × 3, float64 | 359.7 | 121.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,500.0 | 5,550.0 | 2.97× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 809.3 | 272.0 | 2.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,100.0 | 2.98× faster |
| greater equal | 3 elements | 284.9 | 95.7 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,143.4 | 719.5 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,600.0 | 2.98× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,517.5 | 7,547.0 | 2.98× faster |
| intp | scalar 1,024 | 234.3 | 78.5 | 2.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 4,350.0 | 2.99× faster |
| integer power | 3 elements, int64 | 278.6 | 93.0 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 14,178.2 | 4,732.3 | 3.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 239.7 | 80.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,099.9 | 1,700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,499.9 | 2,500.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.1 | 2,400.0 | 3.00× faster |
| eye | 32 × 32 | 1,068.0 | 355.3 | 3.01× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,606.0 | 1,864.0 | 3.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,464.8 | 1,151.6 | 3.01× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,336.3 | 4,432.2 | 3.01× faster |
| sort | 3 elements, non-monotonic | 623.8 | 207.3 | 3.01× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,427.5 | 806.3 | 3.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 576.0 | 191.3 | 3.01× faster |
| right shift | 3 elements | 276.3 | 91.6 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,299.9 | 3.02× faster |
| 3D vector unary plus | pre-existing rows | 269.6 | 89.3 | 3.02× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,977.2 | 985.7 | 3.02× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,671.2 | 7,498.5 | 3.02× faster |
| 2D vector unary plus | pre-existing rows | 270.7 | 89.4 | 3.03× faster |
| mod | 3 elements | 286.3 | 94.5 | 3.03× faster |
| diag | 3 elements | 825.0 | 272.3 | 3.03× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 693.7 | 228.9 | 3.03× faster |
| Output reuse: add | 8 × 3, float64 | 372.8 | 123.0 | 3.03× faster |
| remainder | 3 elements | 301.9 | 99.5 | 3.03× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,930.8 | 1,622.3 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,299.9 | 2,400.0 | 3.04× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 21,344.3 | 6,997.3 | 3.05× faster |
| Output reuse: remainder | 8 × 3, float64 | 587.0 | 192.3 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 567.7 | 185.8 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,450.0 | 4,400.0 | 3.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 608.8 | 198.7 | 3.06× faster |
| Array method: any | 3 elements | 786.5 | 256.5 | 3.07× faster |
| Array method: sum | 1,024 elements | 608.1 | 198.3 | 3.07× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 95.0 | 3.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 584.1 | 190.3 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 557.2 | 181.4 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,195.7 | 714.1 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,202.3 | 715.2 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,094.5 | 679.7 | 3.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,230.2 | 1,372.7 | 3.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 726.2 | 235.5 | 3.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 713.3 | 230.5 | 3.09× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 20,045.8 | 6,473.2 | 3.10× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,632.3 | 6,336.3 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,574.2 | 1,150.0 | 3.11× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 11,094.3 | 3,566.8 | 3.11× faster |
| logical and | 1,024 elements | 1,024.4 | 329.3 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 4,200.0 | 3.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,428.8 | 9,431.7 | 3.12× faster |
| linalg.norm | 1,024 elements | 1,307.1 | 418.6 | 3.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 595.3 | 190.6 | 3.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 619.1 | 198.2 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 2,000.0 | 3.12× faster |
| count nonzero | 128 values, packed bool | 220.5 | 70.5 | 3.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 703.9 | 225.0 | 3.13× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,856.5 | 593.2 | 3.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 595.0 | 190.1 | 3.13× faster |
| Array method: prod | 3 elements | 480.5 | 153.5 | 3.13× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 587.7 | 187.6 | 3.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,725.0 | 550.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,428.9 | 1,093.0 | 3.14× faster |
| random.rand | 3 elements | 425.8 | 135.7 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,218.4 | 706.2 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| eye | 2 × 2 | 766.5 | 243.5 | 3.15× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 879.0 | 279.2 | 3.15× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,919.7 | 17,114.2 | 3.15× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 588.7 | 186.7 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,950.0 | 3.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 367.5 | 116.5 | 3.15× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,268.2 | 3,254.8 | 3.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 177.3 | 3.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 419.5 | 132.8 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,959.4 | 935.9 | 3.16× faster |
| squared distance | 1,024 elements | 1,477.1 | 466.5 | 3.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 460.3 | 145.3 | 3.17× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,940.0 | 8,496.5 | 3.17× faster |
| floor divide | 1,024 elements | 7,925.2 | 2,498.1 | 3.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,009.4 | 632.8 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 849.9 | 3.18× faster |
| random.rand | 1,024 elements | 3,914.5 | 1,231.8 | 3.18× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 17,175.0 | 5,398.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.1 | 2,200.0 | 3.18× faster |
| Output reuse: multiply | 8 × 3, float64 | 372.5 | 117.0 | 3.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 420.3 | 132.0 | 3.18× faster |
| 3D vector negation | pre-existing rows | 276.9 | 86.8 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 350.0 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 4,150.0 | 3.20× faster |
| matmul | 3 elements | 529.6 | 165.1 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,186.3 | 678.5 | 3.22× faster |
| Array method: astype | 1,024 elements | 683.6 | 212.0 | 3.22× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,119.0 | 656.7 | 3.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 386.8 | 119.8 | 3.23× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 721.9 | 223.4 | 3.23× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,499.9 | 1,700.0 | 3.24× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 114,053.8 | 35,242.7 | 3.24× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 592.3 | 183.0 | 3.24× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,838.5 | 567.7 | 3.24× faster |
| 2D vector addition | pre-existing rows | 285.7 | 88.2 | 3.24× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 622.3 | 191.3 | 3.25× faster |
| 3D vector component-wise division | pre-existing rows | 277.3 | 85.2 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,540.0 | 780.0 | 3.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 620.4 | 190.5 | 3.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,750.0 | 3.26× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,296.8 | 34,771.0 | 3.26× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,145.0 | 2,190.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 460.8 | 141.2 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 629.9 | 192.9 | 3.27× faster |
| linalg.det | 32 × 32 | 6,704.7 | 2,052.1 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,350.0 | 3.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 171.1 | 3.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,273.2 | 694.0 | 3.28× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 847.2 | 258.0 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,800.0 | 4,200.0 | 3.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 491.7 | 149.6 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 745.3 | 226.6 | 3.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 710.0 | 3.30× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,263.0 | 3,112.3 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,599.9 | 2,000.0 | 3.30× faster |
| array equiv | 3 elements | 1,134.2 | 343.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 749.2 | 226.6 | 3.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,480.0 | 750.0 | 3.31× faster |
| determinant | 32 × 32 | 6,407.7 | 1,935.2 | 3.31× faster |
| count nonzero | 1,024 elements | 598.0 | 180.5 | 3.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 3,800.0 | 3.32× faster |
| copy | 3 elements | 366.0 | 110.2 | 3.32× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.1 | 84.3 | 3.32× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 611.7 | 184.0 | 3.32× faster |
| integer divide | 3 elements, int64 | 567.0 | 170.5 | 3.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,130.0 | 640.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,003.5 | 301.0 | 3.33× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 492.7 | 147.7 | 3.34× faster |
| dot | 1,024 elements | 841.8 | 252.3 | 3.34× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 672.7 | 201.6 | 3.34× faster |
| logical or | 1,024 elements | 1,076.7 | 322.3 | 3.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 4,100.0 | 3.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,995.3 | 596.9 | 3.34× faster |
| operator.matmul | 1,024 elements | 1,018.7 | 304.7 | 3.34× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,200.0 | 3.34× faster |
| less equal | 1,024 elements | 613.8 | 183.2 | 3.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 3,850.0 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,980.0 | 590.0 | 3.36× faster |
| equal | 1,024 elements | 616.9 | 183.8 | 3.36× faster |
| diff | 3 elements | 1,386.8 | 412.7 | 3.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 470.2 | 139.9 | 3.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 166.4 | 3.36× faster |
| integer operator.multiply | 3 elements, int64 | 285.1 | 84.7 | 3.37× faster |
| less | 1,024 elements | 613.3 | 182.2 | 3.37× faster |
| count nonzero | 16,384 values, packed bool | 833.5 | 247.2 | 3.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.1 | 201.6 | 3.37× faster |
| integer true divide | 3 elements, int64 | 573.5 | 170.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,000.0 | 3.38× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 482.0 | 142.7 | 3.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 741.5 | 219.5 | 3.38× faster |
| greater equal | 1,024 elements | 654.9 | 193.8 | 3.38× faster |
| 2D vector subtraction | pre-existing rows | 285.6 | 84.4 | 3.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,462.1 | 1,022.7 | 3.39× faster |
| 3D vector addition | pre-existing rows | 288.5 | 85.2 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,009.0 | 593.0 | 3.39× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,397.7 | 1,002.3 | 3.39× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 678.2 | 200.0 | 3.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,039.8 | 601.2 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| diff | 1,024 elements | 1,674.5 | 492.0 | 3.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 786.5 | 230.5 | 3.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,650.0 | 4,000.0 | 3.41× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,449.7 | 424.3 | 3.42× faster |
| 2D vector addition | existing row, tuple as left operand | 472.5 | 138.0 | 3.42× faster |
| integer operator.add | 3 elements, int64 | 280.8 | 82.0 | 3.42× faster |
| 3D vector subtraction | pre-existing rows | 294.4 | 85.9 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: fmin | 8 × 3, float64 | 458.5 | 133.7 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,667.6 | 1,068.7 | 3.43× faster |
| all | 1,024 elements | 1,598.5 | 465.5 | 3.43× faster |
| logical xor | 1,024 elements | 977.8 | 284.6 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 710.0 | 3.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,750.0 | 4,000.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,950.8 | 565.6 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 466.2 | 135.1 | 3.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,343.4 | 968.8 | 3.45× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,100.0 | 3.45× faster |
| 2D vector subtraction | existing row, tuple as right operand | 483.7 | 140.1 | 3.45× faster |
| inner | 1,024 elements | 971.8 | 280.5 | 3.46× faster |
| 3D vector component-wise multiplication | pre-existing rows | 297.4 | 85.7 | 3.47× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 661.7 | 190.6 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 705.1 | 203.1 | 3.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,900.1 | 4,000.0 | 3.48× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,064.5 | 593.5 | 3.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,966.5 | 1,138.0 | 3.49× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 123,287.5 | 35,344.7 | 3.49× faster |
| 2D vector subtraction | existing row, tuple as left operand | 478.4 | 136.9 | 3.49× faster |
| greater | 1,024 elements | 649.3 | 185.8 | 3.49× faster |
| squared length | 16,384 values, packed bool | 843.0 | 241.0 | 3.50× faster |
| 3D vector addition | existing row, tuple as right operand | 496.6 | 141.9 | 3.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,299.9 | 1,800.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 14,000.0 | 4,000.0 | 3.50× faster |
| random.uniform | 1,024 elements | 4,808.2 | 1,372.7 | 3.50× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,397.5 | 34,648.0 | 3.50× faster |
| cumprod | 1,024 elements | 4,475.1 | 1,276.6 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,186.3 | 907.8 | 3.51× faster |
| integer operator.not equal | 3 elements, int64 | 285.4 | 81.3 | 3.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| 2D vector addition | existing row, tuple as right operand | 496.7 | 140.9 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,868.7 | 1,097.3 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,999.9 | 1,700.0 | 3.53× faster |
| integer operator.greater equal | 3 elements, int64 | 287.1 | 81.3 | 3.53× faster |
| integer operator.equal | 3 elements, int64 | 287.7 | 81.4 | 3.53× faster |
| broadcast arrays | 1,024 elements | 905.5 | 255.7 | 3.54× faster |
| integer operator.less | 3 elements, int64 | 288.2 | 81.3 | 3.54× faster |
| trace | 32 × 32 | 812.0 | 229.0 | 3.55× faster |
| not equal | 1,024 elements | 655.5 | 184.8 | 3.55× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 25,480.7 | 7,179.9 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 649.2 | 182.8 | 3.55× faster |
| broadcast arrays | 3 elements | 906.5 | 255.2 | 3.55× faster |
| rollaxis | 16 × 64 | 574.8 | 161.8 | 3.55× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,074.5 | 1,146.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| rollaxis | 1 × 3 | 572.5 | 161.0 | 3.56× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,889.3 | 6,996.7 | 3.56× faster |
| array equal | 3 elements | 976.3 | 273.5 | 3.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 311.5 | 87.2 | 3.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 690.2 | 193.0 | 3.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 489.7 | 136.8 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 737.5 | 205.9 | 3.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,000.1 | 3,900.0 | 3.59× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,377.9 | 383.6 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 741.8 | 206.2 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.2 | 567.6 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,533.2 | 982.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 250.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 749.9 | 3.60× faster |
| integer operator.less equal | 3 elements, int64 | 292.4 | 81.2 | 3.60× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,892.0 | 33,844.5 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,023.0 | 561.7 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 653.1 | 181.2 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.4 | 568.7 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| integer operator.bitwise or | 3 elements, int64 | 294.7 | 81.6 | 3.61× faster |
| Output reuse: maximum | 8 × 3, float64 | 375.5 | 103.8 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,130.9 | 863.3 | 3.63× faster |
| ix  | 1,024 elements | 1,517.1 | 418.0 | 3.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 152.3 | 3.63× faster |
| Output reuse: minimum | 8 × 3, float64 | 370.5 | 102.0 | 3.63× faster |
| Arguments: searchsorted right | 8 elements | 672.0 | 185.0 | 3.63× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,832.2 | 2,706.2 | 3.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.5 | 161.7 | 3.63× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,344.7 | 3,395.3 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,296.1 | 906.3 | 3.64× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,912.2 | 33,792.3 | 3.64× faster |
| interp.unordered | 3 elements | 673.0 | 185.0 | 3.64× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,605.2 | 715.8 | 3.64× faster |
| 3D vector subtraction | existing row, tuple as right operand | 517.8 | 142.1 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,437.9 | 668.8 | 3.65× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,242.8 | 615.0 | 3.65× faster |
| vstack | 1,024 elements | 2,020.7 | 554.0 | 3.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 553.1 | 151.6 | 3.65× faster |
| Output reuse: prod | 512 × 3, float64 | 3,810.7 | 1,044.3 | 3.65× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 188.3 | 51.6 | 3.65× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,316.3 | 1,455.5 | 3.65× faster |
| identity | 32 × 32 | 1,380.0 | 377.2 | 3.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.1 | 182.8 | 3.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,827.7 | 1,045.7 | 3.66× faster |
| operator.xor | 3 elements | 297.0 | 81.1 | 3.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.9 | 182.8 | 3.66× faster |
| Output reuse: positive | 512 × 3, float64 | 749.5 | 204.5 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,900.0 | 3.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,487.5 | 1,495.2 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,066.8 | 2,469.5 | 3.67× faster |
| ravel multi index | 3 elements | 673.2 | 183.2 | 3.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 192.2 | 52.3 | 3.67× faster |
| trace | 1 × 3 | 796.2 | 216.5 | 3.68× faster |
| operator.right shift | 3 elements | 299.0 | 81.3 | 3.68× faster |
| Arguments: unique equal nan | 512 elements | 8,275.0 | 2,250.0 | 3.68× faster |
| integer operator.greater | 3 elements, int64 | 300.1 | 81.5 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,843.8 | 1,043.8 | 3.68× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,268.2 | 3,331.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,104.3 | 2,471.5 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,424.8 | 929.7 | 3.68× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 213,163.5 | 57,859.0 | 3.68× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,091.5 | 1,652.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 499.3 | 135.4 | 3.69× faster |
| integer operator.subtract | 3 elements, int64 | 294.2 | 79.7 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 19,436.0 | 5,260.9 | 3.69× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,022.2 | 1,359.2 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 506.3 | 136.9 | 3.70× faster |
| logical not | 1,024 elements | 704.2 | 190.4 | 3.70× faster |
| positive | 1,024 elements | 676.7 | 182.9 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 150.0 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 648.4 | 175.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,423.5 | 923.3 | 3.71× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,958.8 | 528.0 | 3.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 652.7 | 175.8 | 3.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 704.7 | 189.8 | 3.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,169.9 | 584.4 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 638.3 | 171.9 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 433.6 | 116.7 | 3.72× faster |
| array equiv | 1,024 elements | 1,552.5 | 417.5 | 3.72× faster |
| ix  | 3 elements | 1,521.2 | 408.7 | 3.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| repeat | 1,024 elements | 1,966.8 | 528.0 | 3.73× faster |
| operator.left shift | 3 elements | 304.5 | 81.7 | 3.73× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,510.0 | 1,210.0 | 3.73× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 591.8 | 158.6 | 3.73× faster |
| Arguments: take clip | 8 × 3, float64 | 711.3 | 190.5 | 3.73× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 13,723.8 | 3,669.8 | 3.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 587.5 | 157.0 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 655.5 | 175.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | existing row, tuple as left operand | 522.8 | 139.3 | 3.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 521.3 | 138.8 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 495.6 | 131.8 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,375.8 | 896.9 | 3.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 200.0 | 53.1 | 3.77× faster |
| distance | 1,024 elements | 1,835.7 | 486.1 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,399.9 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 450.0 | 3.78× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,561.2 | 677.8 | 3.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 189.1 | 50.0 | 3.78× faster |
| squared length | 1,024 elements | 873.1 | 230.8 | 3.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,867.6 | 1,022.3 | 3.78× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 195.3 | 51.6 | 3.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 2,800.0 | 3.79× faster |
| divmod | 3 elements | 613.1 | 161.9 | 3.79× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,590.3 | 1,212.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,638.3 | 693.7 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,460.0 | 3.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 720.3 | 189.1 | 3.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,414.5 | 896.1 | 3.81× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 196.9 | 51.6 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 534.6 | 140.0 | 3.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.0 | 500.0 | 3.83× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 4,475.0 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 514.1 | 134.2 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 643.0 | 167.6 | 3.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,603.9 | 938.3 | 3.84× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,093.0 | 544.5 | 3.84× faster |
| array equal | 1,024 elements | 1,455.8 | 376.5 | 3.87× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 230.0 | 3.87× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,333.2 | 344.5 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 490.0 | 3.88× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,094.5 | 797.7 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 497.8 | 128.3 | 3.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 397.7 | 102.5 | 3.88× faster |
| interp | 3 elements | 674.2 | 173.7 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 849.9 | 3.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 394.5 | 101.5 | 3.89× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 900.0 | 3.89× faster |
| vecdot | 3 elements | 527.0 | 135.2 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: greater | 8 × 3, float64 | 401.2 | 102.8 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 686.3 | 175.8 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 650.0 | 166.4 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 642.2 | 164.1 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 645.3 | 164.8 | 3.92× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,299.8 | 842.3 | 3.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 653.1 | 166.4 | 3.92× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,700.0 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 696.5 | 177.3 | 3.93× faster |
| Output reuse: less | 8 × 3, float64 | 399.3 | 101.3 | 3.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.3 | 101.5 | 3.94× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,309.5 | 332.0 | 3.94× faster |
| squared length | 128 values, stepped bool | 274.5 | 69.5 | 3.95× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,584.9 | 2,930.6 | 3.95× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,834.8 | 1,473.8 | 3.96× faster |
| identity | 2 × 2 | 1,076.3 | 271.7 | 3.96× faster |
| Output reuse: equal | 8 × 3, float64 | 401.5 | 101.3 | 3.96× faster |
| flatnonzero | 3 elements | 775.5 | 195.5 | 3.97× faster |
| where | 3 elements | 531.5 | 133.6 | 3.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 722.2 | 181.5 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,228.9 | 2,570.3 | 3.98× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,567.5 | 1,643.5 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,782.8 | 696.1 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place floor divide | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| argmax | 1,024 elements | 1,291.2 | 322.8 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 849.9 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,789.1 | 696.9 | 4.00× faster |
| cross | 1,024 × 3 | 17,963.0 | 4,486.8 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 16,869.0 | 4,190.0 | 4.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,627.0 | 896.1 | 4.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,043.8 | 2,464.5 | 4.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 390.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 859.7 | 210.0 | 4.09× faster |
| searchsorted | 3 elements | 648.8 | 158.3 | 4.10× faster |
| full like | 3 elements | 741.0 | 180.7 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 38,617.2 | 9,417.0 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 721.1 | 175.8 | 4.10× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,702.0 | 2,359.8 | 4.11× faster |
| around | 1,024 elements | 927.8 | 225.5 | 4.11× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,586.6 | 3,054.9 | 4.12× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 757.5 | 183.8 | 4.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,264.5 | 791.8 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,299.9 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| vstack | 3 elements | 1,538.8 | 372.7 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,532.4 | 854.7 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,269.5 | 790.6 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,703.0 | 12,457.2 | 4.15× faster |
| integer operator.true divide | 3 elements, int64 | 593.7 | 143.0 | 4.15× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 733.2 | 176.6 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,365.2 | 568.8 | 4.16× faster |
| interp.unordered | 1,024 elements | 42,828.0 | 10,297.5 | 4.16× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,821.7 | 438.0 | 4.16× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,676.5 | 9,773.0 | 4.16× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,133.5 | 5,058.9 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 706.2 | 168.7 | 4.19× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 933.5 | 222.7 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 701.6 | 167.2 | 4.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,292.0 | 544.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,331.6 | 315.6 | 4.22× faster |
| degrees | 1,024 elements | 1,236.2 | 292.9 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,799.9 | 900.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,636.3 | 623.0 | 4.23× faster |
| rad2deg | 1,024 elements | 1,249.1 | 294.7 | 4.24× faster |
| cumsum | 1,024 elements | 4,537.5 | 1,069.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,023.0 | 476.0 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,560.5 | 837.5 | 4.25× faster |
| full | 3 elements | 576.0 | 135.2 | 4.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,851.6 | 903.9 | 4.26× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 561.8 | 131.8 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 847.3 | 198.5 | 4.27× faster |
| meshgrid | two 32-element vectors | 7,444.2 | 1,738.5 | 4.28× faster |
| repeat | 3 elements | 615.8 | 143.7 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 349.9 | 4.29× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.3 | 363.5 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 871.3 | 202.5 | 4.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,606.2 | 837.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| hypot | 1,024 elements | 3,107.1 | 721.0 | 4.31× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,080.0 | 4.31× faster |
| Output reuse: argmax | 8 × 3, float64 | 622.8 | 144.2 | 4.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,561.7 | 590.6 | 4.34× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,212.2 | 14,555.5 | 4.34× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,526.8 | 351.2 | 4.35× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 478.5 | 110.0 | 4.35× faster |
| vecdot | 1,024 elements | 984.8 | 225.7 | 4.36× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 515.0 | 118.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 399.9 | 4.38× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 481.0 | 109.7 | 4.38× faster |
| operator.matmul | 3 elements | 555.5 | 126.3 | 4.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| stack | 1,024 elements | 2,020.5 | 459.1 | 4.40× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,826.0 | 25,849.0 | 4.40× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,611.0 | 364.7 | 4.42× faster |
| integer true divide | 1,024 elements, int64 | 1,757.9 | 397.8 | 4.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 722.7 | 163.3 | 4.43× faster |
| round | 1,024 elements | 813.6 | 183.8 | 4.43× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,473.2 | 25,855.3 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 349.9 | 4.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,570.3 | 578.9 | 4.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 883.0 | 198.5 | 4.45× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,015.7 | 452.5 | 4.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,638.3 | 591.4 | 4.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 622.7 | 139.5 | 4.46× faster |
| take | 3 elements | 644.0 | 144.2 | 4.47× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,009.8 | 449.2 | 4.47× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,732.1 | 387.0 | 4.48× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,660.0 | 370.0 | 4.49× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,012.5 | 447.7 | 4.50× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,197.5 | 10,497.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Arguments: index range | 8 × 3, float64 | 1,271.0 | 282.3 | 4.50× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,006.2 | 445.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.8 | 564.8 | 4.52× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,928.8 | 23,011.3 | 4.52× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,714.7 | 379.5 | 4.52× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 697.3 | 154.3 | 4.52× faster |
| broadcast shapes | 1,024 elements | 907.7 | 200.3 | 4.53× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,787.7 | 394.3 | 4.53× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.8 | 64.8 | 4.53× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,636.5 | 25,060.8 | 4.53× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,900.5 | 23,115.0 | 4.54× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,180.0 | 4.54× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,885.3 | 415.0 | 4.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 427.2 | 93.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 349.9 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 349.9 | 4.57× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,454.8 | 536.5 | 4.58× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,244.5 | 24,955.5 | 4.58× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,892.0 | 413.2 | 4.58× faster |
| Array method: mean | 1,024 elements | 1,636.0 | 357.0 | 4.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 116,047.8 | 25,306.0 | 4.59× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,424.3 | 528.2 | 4.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,093.4 | 455.5 | 4.60× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,870.0 | 1,059.5 | 4.60× faster |
| integer divide | 1,024 elements, int64 | 1,814.4 | 392.1 | 4.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 469.8 | 101.5 | 4.63× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,693.6 | 2,955.7 | 4.63× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,027.8 | 9,707.0 | 4.64× faster |
| broadcast shapes | 3 elements | 927.3 | 199.5 | 4.65× faster |
| Array protocol: contains | 1,024 int64 elements | 1,217.7 | 261.5 | 4.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,070.3 | 444.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,512.7 | 324.0 | 4.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,077.7 | 444.1 | 4.68× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,785.0 | 380.0 | 4.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,390.2 | 720.7 | 4.70× faster |
| ptp | 1,024 elements | 1,715.0 | 364.3 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,397.7 | 720.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,351.7 | 284.5 | 4.75× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,769.0 | 371.0 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 62.5 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 298.4 | 62.5 | 4.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 476.5 | 99.8 | 4.77× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,955.0 | 5,850.0 | 4.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,348.4 | 491.4 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,302.3 | 271.5 | 4.80× faster |
| ravel multi index | 1,024 elements | 3,735.0 | 778.3 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,730.0 | 1,190.0 | 4.82× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,285.0 | 5,250.0 | 4.82× faster |
| moveaxis | 1 × 3 | 1,790.2 | 371.7 | 4.82× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,203.1 | 457.4 | 4.82× faster |
| hstack | 1,024 elements | 1,564.0 | 324.2 | 4.82× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,214.3 | 1,080.3 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.2 | 554.7 | 4.83× faster |
| Array method: any | 1,024 elements | 1,258.0 | 260.2 | 4.83× faster |
| around | 3 elements | 705.8 | 145.5 | 4.85× faster |
| moveaxis | 16 × 64 | 1,844.5 | 380.0 | 4.85× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,265.0 | 6,825.0 | 4.87× faster |
| indices | 32 × 32 | 2,535.0 | 519.5 | 4.88× faster |
| argmin | 3 elements | 698.0 | 143.0 | 4.88× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,991.8 | 407.3 | 4.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 474.5 | 97.0 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,483.2 | 303.1 | 4.89× faster |
| inner | 3 elements | 543.3 | 111.0 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 969.1 | 197.7 | 4.90× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,788.2 | 363.5 | 4.92× faster |
| Arguments: fromiter count | 512 Python integers | 7,090.0 | 1,440.0 | 4.92× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,963.0 | 397.8 | 4.93× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,145.0 | 6,105.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,269.1 | 257.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,552.5 | 515.2 | 4.95× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 176,788.5 | 35,664.0 | 4.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.5 | 94.5 | 4.96× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 514.3 | 4.96× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,590.0 | 320.0 | 4.97× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 470.0 | 4.98× faster |
| argsort | 3 elements, non-monotonic | 786.8 | 157.8 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,434.8 | 287.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| broadcast to | 1,024 elements | 1,601.5 | 319.8 | 5.01× faster |
| 2D vector cross product | pre-existing rows | 369.5 | 73.6 | 5.02× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,845.0 | 6,535.0 | 5.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,362.5 | 1,065.6 | 5.03× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,380.5 | 273.4 | 5.05× faster |
| Output reuse: left shift | 8 × 3, int64 | 477.3 | 94.5 | 5.05× faster |
| argmax | 3 elements | 735.2 | 145.5 | 5.05× faster |
| stack | 3 elements | 1,428.8 | 282.7 | 5.05× faster |
| broadcast to | 3 elements | 1,610.0 | 317.5 | 5.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,740.0 | 5,270.0 | 5.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 424.8 | 83.7 | 5.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,390.0 | 470.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 450.0 | 5.11× faster |
| Array method: sum | 3 elements | 418.1 | 81.8 | 5.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,395.7 | 663.3 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,751.6 | 2,685.5 | 5.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,849.6 | 556.3 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,024.2 | 199.2 | 5.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 909.4 | 176.6 | 5.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,346.0 | 261.2 | 5.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,724.6 | 721.1 | 5.17× faster |
| array | 1,024 elements | 21,024.0 | 4,069.9 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,275.0 | 246.5 | 5.17× faster |
| sum | 1,024 elements | 1,117.8 | 215.9 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,210.0 | 5,220.0 | 5.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.4 | 175.8 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,865.0 | 4,960.0 | 5.21× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 720.0 | 5.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 420.0 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,126.8 | 1,165.0 | 5.26× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,966.0 | 2,653.1 | 5.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,580.0 | 1,060.0 | 5.26× faster |
| fromiter | 1,024 elements | 13,848.5 | 2,630.5 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,304.7 | 247.7 | 5.27× faster |
| nonzero | 1,024 elements | 3,127.7 | 591.8 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,359.4 | 1,013.3 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,299.9 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,299.9 | 1,000.0 | 5.30× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 150.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 3,182.2 | 596.0 | 5.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,433.6 | 2,700.4 | 5.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,275.0 | 610.9 | 5.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,820.0 | 5,000.0 | 5.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,975.0 | 5,020.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 953.5 | 177.3 | 5.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 955.5 | 177.3 | 5.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| flatnonzero | 1,024 elements | 3,346.5 | 619.0 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,480.0 | 5,250.0 | 5.42× faster |
| take | 1,024 elements | 2,497.8 | 460.3 | 5.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.7 | 556.3 | 5.44× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,871.5 | 343.3 | 5.45× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,532.3 | 280.5 | 5.46× faster |
| zeros like: dtype=float | 512 elements | 930.0 | 170.0 | 5.47× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 549.9 | 100.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,299.9 | 600.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,550.3 | 1,187.0 | 5.52× faster |
| interp | 1,024 elements | 4,810.0 | 871.2 | 5.52× faster |
| zeros like | 1,024 elements | 920.5 | 166.6 | 5.53× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 170.0 | 5.53× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,365.0 | 4,940.0 | 5.54× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,544.2 | 278.5 | 5.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,909.8 | 1,787.2 | 5.54× faster |
| amax | 1,024 elements | 1,062.0 | 191.5 | 5.55× faster |
| 2D vector dot product | pre-existing rows | 414.3 | 74.7 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,000.0 | 5.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| expand dims | 3 elements | 1,130.7 | 201.8 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,357.4 | 2,558.2 | 5.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,341.8 | 595.3 | 5.61× faster |
| expand dims | 1,024 elements | 1,139.0 | 202.5 | 5.62× faster |
| Output reuse: var | 512 × 3, float64 | 13,369.0 | 2,375.8 | 5.63× faster |
| unique: return index | 512 elements | 13,285.0 | 2,360.0 | 5.63× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,758.5 | 311.8 | 5.64× faster |
| fabs | 1,024 elements | 1,559.0 | 276.3 | 5.64× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 140.0 | 5.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,377.7 | 2,547.7 | 5.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,750.0 | 310.0 | 5.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.9 | 900.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,225.4 | 2,507.8 | 5.67× faster |
| Output reuse: stack | 8 × 3, float64 | 1,619.5 | 284.5 | 5.69× faster |
| amin | 1,024 elements | 1,063.5 | 186.8 | 5.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,880.0 | 330.0 | 5.70× faster |
| Output reuse: std | 512 × 3, float64 | 13,897.2 | 2,432.5 | 5.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,585.9 | 2,549.6 | 5.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,468.0 | 2,528.9 | 5.72× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,489.5 | 783.2 | 5.73× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,603.1 | 2,544.5 | 5.74× faster |
| meshgrid | two 3-element vectors | 6,581.8 | 1,146.5 | 5.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 400.0 | 5.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,725.8 | 2,560.2 | 5.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,365.2 | 584.4 | 5.76× faster |
| argwhere | 1,024 elements | 4,238.1 | 735.8 | 5.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,714.5 | 2,550.0 | 5.77× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,520.0 | 610.0 | 5.77× faster |
| split | 1,024 elements | 4,429.0 | 767.0 | 5.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,490.0 | 430.0 | 5.79× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 453.1 | 78.1 | 5.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 78.1 | 5.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 885.9 | 152.7 | 5.80× faster |
| array split | 1,024 elements | 4,227.2 | 725.5 | 5.83× faster |
| 3D vector dot product | pre-existing rows | 419.2 | 71.8 | 5.84× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 456.2 | 78.1 | 5.84× faster |
| Output reuse: amin | 8 × 3, float64 | 1,253.2 | 214.5 | 5.84× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 100,136.5 | 17,097.5 | 5.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,072.3 | 183.0 | 5.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,732.2 | 806.5 | 5.87× faster |
| Output reuse: stack | 512 × 3, float64 | 4,758.7 | 811.0 | 5.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 310.0 | 5.87× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,757.2 | 299.0 | 5.88× faster |
| round | 3 elements | 616.9 | 104.9 | 5.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,997.7 | 1,018.8 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 958.6 | 162.5 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 453.1 | 76.6 | 5.92× faster |
| split | 3 elements | 3,856.0 | 651.5 | 5.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 454.7 | 76.6 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 454.7 | 76.6 | 5.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,845.0 | 310.0 | 5.95× faster |
| argmin | 1,024 elements | 1,286.5 | 215.7 | 5.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,500.0 | 2,260.0 | 5.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,078.1 | 179.7 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,400.0 | 400.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,440.0 | 2,240.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,315.2 | 219.1 | 6.00× faster |
| Array method: mean | 3 elements | 1,412.0 | 235.0 | 6.01× faster |
| Output reuse: amax | 8 × 3, float64 | 1,322.7 | 220.0 | 6.01× faster |
| dot | 3 elements | 430.6 | 71.5 | 6.02× faster |
| searchsorted | 1,024 elements | 10,112.0 | 1,675.5 | 6.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,995.0 | 330.0 | 6.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,480.0 | 410.0 | 6.05× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,975.0 | 2,310.0 | 6.05× faster |
| array split | 3 elements | 3,555.5 | 587.5 | 6.05× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,911.7 | 1,637.7 | 6.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,740.0 | 2,270.0 | 6.05× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,105.0 | 2,330.0 | 6.05× faster |
| radians | 1,024 elements | 1,240.1 | 204.8 | 6.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,310.0 | 1,370.0 | 6.07× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 140.0 | 6.07× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,360.8 | 3,018.2 | 6.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,532.3 | 415.3 | 6.10× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 45,012.5 | 7,381.2 | 6.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,365.2 | 2,507.0 | 6.13× faster |
| Arguments: std correction | 512 × 3, float64 | 14,160.0 | 2,310.0 | 6.13× faster |
| deg2rad | 1,024 elements | 1,238.7 | 200.5 | 6.18× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,586.8 | 16,895.3 | 6.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,524.0 | 17,011.8 | 6.20× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,787.3 | 287.5 | 6.22× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,526.3 | 16,761.3 | 6.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,473.0 | 556.3 | 6.24× faster |
| random.randint | 1,024 elements | 8,453.5 | 1,351.0 | 6.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,360.2 | 535.9 | 6.27× faster |
| bincount | 1,024 elements | 1,646.0 | 262.5 | 6.27× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,853.7 | 16,837.3 | 6.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,525.0 | 560.0 | 6.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,675.5 | 583.8 | 6.30× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,915.7 | 2,353.5 | 6.34× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,345.0 | 370.0 | 6.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 175.0 | 6.34× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,144.3 | 494.7 | 6.36× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 490.2 | 76.8 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,199.9 | 500.0 | 6.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| isneginf | 1,024 elements | 1,342.0 | 208.8 | 6.43× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 493.5 | 76.5 | 6.45× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 57.8 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 570.0 | 6.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 376.6 | 57.8 | 6.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,805.0 | 430.0 | 6.52× faster |
| cumsum | 3 elements | 961.5 | 147.0 | 6.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,551.8 | 24,807.5 | 6.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 700.0 | 6.64× faster |
| ones like | 3 elements | 887.8 | 133.5 | 6.65× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 384.4 | 57.8 | 6.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,999.9 | 749.9 | 6.67× faster |
| Arguments: interp period | 8 elements | 6,086.8 | 904.8 | 6.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,368.0 | 499.2 | 6.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,240.0 | 1,220.0 | 6.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,757.0 | 556.2 | 6.75× faster |
| diagflat | 32 elements | 2,911.8 | 430.2 | 6.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,760.0 | 2,310.0 | 6.82× faster |
| outer | 3 elements | 1,245.3 | 182.5 | 6.82× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,688.5 | 1,984.5 | 6.90× faster |
| random.uniform | 3 elements | 1,234.2 | 178.0 | 6.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 553.7 | 79.5 | 6.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| unique: return index | 8 elements | 2,835.0 | 405.0 | 7.00× faster |
| Output reuse: round | 8 × 3, float64 | 605.5 | 86.5 | 7.00× faster |
| any | 3 elements | 1,199.0 | 170.8 | 7.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,608.8 | 227.7 | 7.07× faster |
| Output reuse: logical and | 8 × 3, float64 | 957.5 | 134.3 | 7.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,184.0 | 166.0 | 7.13× faster |
| cumprod | 3 elements | 831.9 | 116.4 | 7.15× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,550.3 | 216.7 | 7.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,299.9 | 600.0 | 7.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| prod | 3 elements | 1,014.0 | 141.3 | 7.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,538.7 | 490.6 | 7.21× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 298,521.0 | 41,292.5 | 7.23× faster |
| Output reuse: sum | 8 × 3, float64 | 1,177.5 | 162.8 | 7.23× faster |
| squared length | 3 elements | 448.7 | 62.0 | 7.24× faster |
| tile | 1,024 elements | 2,269.0 | 312.8 | 7.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 390.0 | 7.26× faster |
| isneginf | 3 elements | 959.8 | 132.2 | 7.26× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,868.2 | 257.2 | 7.26× faster |
| interp.periodic | 3 elements | 5,996.7 | 825.5 | 7.26× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,288.5 | 177.2 | 7.27× faster |
| Output reuse: prod | 8 × 3, float64 | 1,115.5 | 152.0 | 7.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,585.5 | 352.3 | 7.34× faster |
| Arguments: index memoryview | 8 × 3, float64 | 930.8 | 125.5 | 7.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,594.2 | 213.0 | 7.48× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| hstack | 3 elements | 1,100.9 | 146.6 | 7.51× faster |
| Arguments: unique options | 512 elements | 20,545.0 | 2,730.0 | 7.53× faster |
| 3D vector squared length | pre-existing rows | 467.0 | 62.0 | 7.53× faster |
| sort | 64 × 64, bool, strided axis 0 | 30,430.5 | 4,032.7 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D vector squared length | pre-existing rows | 468.5 | 61.7 | 7.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| clip | 3 elements | 1,260.9 | 165.9 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 300.0 | 7.67× faster |
| ones | 3 elements | 645.6 | 84.2 | 7.67× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,325.8 | 172.5 | 7.69× faster |
| ptp | 3 elements | 1,496.8 | 194.5 | 7.70× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 140.0 | 7.71× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,170.0 | 151.5 | 7.72× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,550.0 | 7.74× faster |
| var | 1,024 elements | 5,781.0 | 746.2 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 50,851.8 | 6,536.0 | 7.78× faster |
| indices | 2 × 2 | 1,735.7 | 222.5 | 7.80× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,737.8 | 1,370.8 | 7.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,820.0 | 360.0 | 7.83× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 931.7 | 118.7 | 7.85× faster |
| Output reuse: logical xor | 8 × 3, float64 | 888.8 | 113.0 | 7.87× faster |
| diagflat | 3 elements | 2,593.8 | 328.0 | 7.91× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,690.0 | 340.0 | 7.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,157.7 | 146.2 | 7.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 650.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,165.0 | 395.0 | 8.01× faster |
| mean | 1,024 elements | 2,267.8 | 282.7 | 8.02× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,272.3 | 158.5 | 8.03× faster |
| std | 1,024 elements | 6,181.7 | 770.0 | 8.03× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,500.0 | 8.10× faster |
| zeros like | 3 elements | 739.1 | 91.2 | 8.10× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,357.5 | 290.5 | 8.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,070.0 | 2,590.0 | 8.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,105.2 | 135.7 | 8.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 916.7 | 112.2 | 8.17× faster |
| isposinf | 1,024 elements | 1,738.0 | 211.5 | 8.22× faster |
| linspace: dtype=float64 | 8 samples | 2,975.0 | 360.0 | 8.26× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,569.8 | 188.5 | 8.33× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,275.5 | 272.3 | 8.36× faster |
| sum | 128 values, packed bool | 1,340.3 | 160.0 | 8.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,375.0 | 1,590.0 | 8.41× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 150.0 | 8.47× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 560.0 | 8.48× faster |
| Array method: all | 3 elements | 679.0 | 78.9 | 8.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,195.0 | 138.8 | 8.61× faster |
| Output reuse: all | 8 × 3, float64 | 1,181.7 | 136.7 | 8.64× faster |
| linspace: dtype=int64 | 8 samples | 3,560.0 | 410.0 | 8.68× faster |
| amax | 3 elements | 891.2 | 102.0 | 8.74× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,745.7 | 199.3 | 8.76× faster |
| amin | 3 elements | 888.3 | 101.3 | 8.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.1 | 800.0 | 8.88× faster |
| squared length | 16,384 values, stepped bool | 5,372.5 | 604.0 | 8.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,092.5 | 122.8 | 8.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,430.0 | 160.0 | 8.94× faster |
| linspace: dtype=bool | 8 samples | 3,130.0 | 350.0 | 8.94× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,689.3 | 188.0 | 8.99× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,124.5 | 124.0 | 9.07× faster |
| isposinf | 3 elements | 1,171.8 | 129.0 | 9.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,792.6 | 196.9 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,791.8 | 196.1 | 9.14× faster |
| Output reuse: take | 512 × 3, float64 | 3,617.2 | 391.3 | 9.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.1 | 799.9 | 9.38× faster |
| 2D vector squared distance | pre-existing rows | 711.8 | 75.8 | 9.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 270.0 | 9.48× faster |
| squared distance | 3 elements | 713.8 | 75.0 | 9.52× faster |
| sum | 3 elements | 924.9 | 96.8 | 9.55× faster |
| distance | 3 elements | 1,137.0 | 118.7 | 9.58× faster |
| linspace: retstep=True | 8 samples | 2,785.0 | 290.0 | 9.60× faster |
| roll | 1,024 elements | 4,241.7 | 439.0 | 9.66× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,209.2 | 125.0 | 9.67× faster |
| linspace | 1,024 elements | 3,423.5 | 353.3 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| any | 1,024 elements | 1,679.5 | 172.8 | 9.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 240.0 | 9.79× faster |
| Output reuse: any | 512 × 3, float64 | 4,327.2 | 440.0 | 9.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,480.0 | 250.0 | 9.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,274.3 | 127.5 | 9.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,999.9 | 500.0 | 10.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.1 | 700.0 | 10.00× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,800.0 | 179.7 | 10.02× faster |
| 3D vector squared distance | pre-existing rows | 753.5 | 75.2 | 10.02× faster |
| 3D vector length (norm) | pre-existing rows | 813.5 | 80.9 | 10.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,110.0 | 805.0 | 10.07× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,419.2 | 140.5 | 10.10× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,069.0 | 204.0 | 10.14× faster |
| 3D vector distance | pre-existing rows | 1,146.1 | 112.8 | 10.16× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,360.0 | 330.0 | 10.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| all | 3 elements | 1,176.2 | 113.2 | 10.39× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,694.1 | 162.5 | 10.43× faster |
| linalg.norm | 3 elements | 815.1 | 77.4 | 10.53× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,789.5 | 169.5 | 10.56× faster |
| Output reuse: all | 512 × 3, float64 | 4,638.0 | 437.3 | 10.61× faster |
| 2D vector distance | pre-existing rows | 1,184.7 | 111.5 | 10.63× faster |
| Output reuse: isneginf | 8 × 3, float64 | 918.0 | 86.3 | 10.64× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.7 | 164.0 | 10.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,499.9 | 700.0 | 10.71× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,750.0 | 1,185.0 | 10.76× faster |
| random.randint | 3 elements | 2,602.3 | 241.5 | 10.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,550.0 | 700.0 | 10.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,699.9 | 250.0 | 10.80× faster |
| 2D vector length (norm) | pre-existing rows | 817.8 | 75.6 | 10.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,785.0 | 2,460.0 | 10.89× faster |
| mean | 3 elements | 1,664.2 | 152.5 | 10.91× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,747.5 | 159.5 | 10.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,130.0 | 11.06× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,767.0 | 158.7 | 11.13× faster |
| linalg.det | 3 × 3 | 1,506.7 | 135.2 | 11.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,145.0 | 2,435.0 | 11.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,120.0 | 11.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 600.0 | 11.25× faster |
| determinant | 3 × 3 | 1,576.1 | 139.8 | 11.27× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,105.0 | 2,480.0 | 11.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 300.0 | 11.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,635.0 | 2,490.0 | 11.50× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,714.7 | 1,102.0 | 11.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 140.0 | 11.71× faster |
| tile | 3 elements | 1,740.5 | 148.0 | 11.76× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,995.0 | 1,010.0 | 11.88× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,384.0 | 453.0 | 11.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 210.2 | 11.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 600.0 | 11.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,929.7 | 161.7 | 11.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,504.7 | 209.4 | 11.96× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,588.8 | 132.5 | 11.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 300.0 | 12.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.1 | 550.0 | 12.18× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,499.0 | 122.0 | 12.29× faster |
| isclose | 16 × 16, strided float64, broadcast column | 12,589.8 | 1,008.7 | 12.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 300.0 | 12.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,900.0 | 1,960.0 | 12.70× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 14,150.0 | 1,110.0 | 12.75× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,240.5 | 253.3 | 12.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,119.8 | 164.8 | 12.86× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,125.0 | 1,950.0 | 12.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,097.3 | 162.5 | 12.91× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 211,328.8 | 16,279.0 | 12.98× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 110,938.0 | 8,544.2 | 12.98× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,315.2 | 178.1 | 13.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,872.5 | 141.3 | 13.25× faster |
| argwhere | 3 elements | 1,491.1 | 112.3 | 13.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,550.0 | 1,910.0 | 13.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 150.0 | 13.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,470.0 | 555.0 | 13.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,760.0 | 1,910.0 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 200.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 500.0 | 13.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.1 | 500.0 | 13.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,154.3 | 85.3 | 13.53× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,269.6 | 167.4 | 13.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.1 | 500.0 | 13.80× faster |
| Output reuse: mean | 8 × 3, float64 | 2,270.5 | 163.5 | 13.89× faster |
| nanmin | 3 elements, finite/NaN | 1,750.5 | 124.5 | 14.06× faster |
| nanmax | 3 elements, finite/NaN | 1,777.2 | 125.3 | 14.18× faster |
| normalize | 3 elements | 1,276.1 | 89.9 | 14.19× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| unique: return counts | 8 elements | 5,290.0 | 370.0 | 14.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,650.0 | 600.0 | 14.42× faster |
| random.seed | seed value | 1,516.2 | 104.0 | 14.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.1 | 500.0 | 14.60× faster |
| 3D vector normalization | pre-existing rows | 1,311.4 | 89.7 | 14.62× faster |
| roll | 3 elements | 3,901.5 | 265.2 | 14.71× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,900.0 | 400.0 | 14.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,566.8 | 172.7 | 14.86× faster |
| 2D vector normalization | pre-existing rows | 1,307.1 | 87.7 | 14.90× faster |
| Output reuse: var | 8 × 3, float64 | 5,458.7 | 362.3 | 15.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,524.2 | 3,724.0 | 15.18× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 1,950.0 | 15.20× faster |
| linspace | 3 elements | 2,773.7 | 182.1 | 15.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,459.3 | 484.5 | 15.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 1,930.0 | 15.70× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,679.7 | 167.5 | 16.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,748.5 | 355.2 | 16.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 400.0 | 16.25× faster |
| Array protocol: contains | 3 int64 elements | 975.0 | 59.7 | 16.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 400.0 | 16.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.2 | 157.0 | 16.71× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 35,055.0 | 2,060.0 | 17.02× faster |
| nansum | 3 elements, finite/NaN | 2,384.0 | 136.7 | 17.44× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,670.0 | 1,930.0 | 17.45× faster |
| Arguments: unique options | 8 elements | 8,362.8 | 446.8 | 18.72× faster |
| Arguments: unique equal nan | 8 elements | 5,018.0 | 263.7 | 19.03× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,919.3 | 205.7 | 19.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,555.0 | 280.3 | 19.82× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,903.3 | 195.8 | 19.94× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,489.7 | 123.2 | 20.21× faster |
| Arguments: var correction | 8 × 3, float64 | 5,933.3 | 281.5 | 21.08× faster |
| unique: return counts | 512 elements | 7,350.0 | 340.0 | 21.62× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,407.0 | 243.5 | 22.21× faster |
| sum | 16,384 values, packed bool | 6,569.0 | 291.0 | 22.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,263.7 | 799.8 | 22.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,872.8 | 254.3 | 23.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,729.2 | 245.7 | 23.32× faster |
| Arguments: std correction | 8 × 3, float64 | 6,074.2 | 246.5 | 24.64× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,022.0 | 464.3 | 25.89× faster |
| unique | 1,024 elements | 12,486.0 | 440.6 | 28.34× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 25,963.0 | 912.5 | 28.45× faster |
| unique | 3 elements | 4,900.0 | 162.8 | 30.10× faster |
| std | 3 elements | 5,338.0 | 164.7 | 32.41× faster |
| isclose | 3 elements | 8,428.5 | 253.8 | 33.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,641.5 | 530.5 | 35.14× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 190,560.0 | 5,310.0 | 35.89× faster |
| unique: axis=0, return counts | 512 × 2 | 144,530.0 | 3,910.0 | 36.96× faster |
| unique: axis=0, return index | 8 × 2 | 14,465.0 | 390.0 | 37.09× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,415.0 | 560.0 | 38.24× faster |
| var | 3 elements | 4,993.0 | 128.5 | 38.86× faster |
| unique: axis=0, return index | 512 × 2 | 146,095.0 | 3,640.0 | 40.14× faster |
| unique: axis=0, return counts | 8 × 2 | 16,290.0 | 400.0 | 40.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 162,760.0 | 3,960.0 | 41.10× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 70,186.5 | 1,619.3 | 43.34× faster |
| allclose | 3 elements | 9,490.3 | 182.3 | 52.06× faster |
| cross | 3 elements | 10,366.0 | 99.3 | 104.39× faster |
| 3D vector cross product | pre-existing rows | 10,005.0 | 94.5 | 105.87× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 23,113.3 | 190.7 | 121.20× faster |
| Array protocol: repr | 3 int64 elements | 11,332.0 | 90.0 | 125.91× faster |
| coplanar | 4 points | 12,934.3 | 70.5 | 183.47× faster |
| coplanar | 1,024 points | 826,464.2 | 1,037.5 | 796.59× faster |
| get vector math | Python setting | — | 56.1 | — |
| set vector math | Python setting | — | 53.3 | — |
| vector math | Python setting | — | 867.5 | — |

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
