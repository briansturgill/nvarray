# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-21 14:06 MST on **fluffy**

Transcendental math: **scalar default**

**5641 benchmark measurements** · **2819 NumPy comparisons**

nvarray faster than NumPy: **2781/2819**
Output reuse at or above 2.0× NumPy: **661/810**
Median nvarray vs NumPy: **3.04× faster** · Average nvarray vs NumPy: **4.52× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 242,253.5 | 339,132.5 | 1.40× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 200,239.7 | 268,843.2 | 1.34× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 627.3 | 809.4 | 1.29× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,973.5 | 5,125.8 | 1.29× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 635.2 | 807.0 | 1.27× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 681.2 | 865.2 | 1.27× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 616.4 | 774.6 | 1.26× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 621.5 | 778.9 | 1.25× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 719.5 | 890.6 | 1.24× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,388.8 | 4,176.0 | 1.23× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 623.8 | 751.2 | 1.20× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,927.9 | 199,162.1 | 1.20× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 631.6 | 755.5 | 1.20× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 424.2 | 493.0 | 1.16× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,582.7 | 193,511.6 | 1.16× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 165,571.4 | 191,750.6 | 1.16× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,241.7 | 2,545.0 | 1.14× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 35,937 × 9 by 35,937 × 1, float64/float64 | 171,108.2 | 194,162.4 | 1.13× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 512 × 9 by 512 × 1, float64/float64 | 2,918.2 | 3,278.0 | 1.12× slower |
| 2D less with matrix and column broadcast **NumPy wins** | 512 × 1 by 512 × 9, float64/float64 | 2,798.5 | 3,082.7 | 1.10× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,557.4 | 9,193.7 | 1.07× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 281,391.2 | 295,267.5 | 1.05× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,854.3 | 9,282.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 71.5 | 73.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 71.7 | 73.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 72.0 | 73.5 | 1.02× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,732.0 | 8,875.4 | 1.02× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,070.2 | 2,101.0 | 1.01× slower |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,827.0 | 2,866.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 72.0 | 72.7 | 1.01× slower |
| Array method: tolist **NumPy wins** | 3 elements | 131.9 | 133.2 | 1.01× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,932.7 | 7,987.5 | 1.01× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,720.5 | 7,770.0 | 1.01× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,865.0 | 28,033.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.4 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,717.2 | 11,695.7 | 1.00× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,912.0 | 2,897.8 | 1.00× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,505.2 | 5,478.0 | 1.00× faster |
| sin | 1,024 elements | 3,966.0 | 3,936.3 | 1.01× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,070.3 | 2,054.2 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,900.0 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,738.0 | 27,449.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,600.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,632.5 | 7,491.7 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,806.0 | 9,621.5 | 1.02× faster |
| arctan2 | 1,024 elements | 8,866.9 | 8,679.5 | 1.02× faster |
| sinh | 1,024 elements | 6,466.2 | 6,323.5 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,759.9 | 86,747.7 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,806.7 | 5,672.2 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,623.5 | 11,339.7 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,191.5 | 6,039.2 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,921.7 | 4,799.5 | 1.03× faster |
| tan | 1,024 elements | 4,597.2 | 4,475.3 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,656.0 | 10,361.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,767.5 | 6,580.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| log1p | 1,024 elements | 5,003.7 | 4,837.5 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,588.5 | 9,263.2 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 220.5 | 212.7 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| arcsinh | 1,024 elements | 7,296.0 | 7,003.0 | 1.04× faster |
| log10 | 1,024 elements | 5,317.7 | 5,096.7 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,150.0 | 12,600.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,200.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,159.0 | 3,979.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| arctan | 1,024 elements | 3,457.2 | 3,301.0 | 1.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,050.0 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,792.0 | 7,417.0 | 1.05× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,496.5 | 6,165.5 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,100.0 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,710.0 | 9,211.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,205.0 | 15,323.0 | 1.06× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 194,033.4 | 183,155.9 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,796.5 | 73,198.4 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 6,002.5 | 5,643.5 | 1.06× faster |
| expm1 | 1,024 elements | 3,968.2 | 3,715.5 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,473.0 | 6,052.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.0 | 1.07× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 196,687.9 | 182,854.1 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 2,240.0 | 2,080.0 | 1.08× faster |
| arccos | 1,024 elements | 4,469.9 | 4,148.9 | 1.08× faster |
| cos | 1,024 elements | 4,379.9 | 4,060.3 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,300.0 | 1.08× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,880.5 | 8,209.8 | 1.08× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,987.7 | 5,501.2 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| power | 1,024 elements | 6,826.4 | 6,197.6 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 111.0 | 100.5 | 1.10× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,135.0 | 1,932.0 | 1.11× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,861.5 | 2,575.5 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,937.0 | 1,742.8 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.3 | 86.7 | 1.11× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,118.5 | 2,804.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,951.2 | 52,616.7 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 111.5 | 99.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 279.8 | 249.6 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,826.2 | 10,540.2 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,956.0 | 67,696.2 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,981.2 | 7,940.2 | 1.13× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,864.5 | 2,531.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.0 | 203.0 | 1.13× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 297,141.0 | 261,811.0 | 1.13× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 295,533.5 | 259,901.0 | 1.14× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,873.8 | 7,803.9 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: reshape | 1,024 elements | 172.5 | 150.2 | 1.15× faster |
| Array method: transpose | 3 elements | 185.0 | 161.0 | 1.15× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,153.7 | 8,752.2 | 1.16× faster |
| Array method: transpose | 1,024 elements | 188.8 | 161.5 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 120.5 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,454.7 | 4,604.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,236.9 | 1,040.7 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| pow | 1,024 elements | 7,217.4 | 6,048.1 | 1.19× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,076.5 | 1,737.0 | 1.20× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 602,024.5 | 501,239.5 | 1.20× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,922.5 | 7,390.0 | 1.21× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,431.0 | 2,833.5 | 1.21× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 658.6 | 539.5 | 1.22× faster |
| log2 | 1,024 elements | 3,664.0 | 2,999.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 110.6 | 90.1 | 1.23× faster |
| Array method: ravel | 3 elements | 110.8 | 90.1 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 8,950.0 | 1.24× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,553.5 | 4,445.5 | 1.25× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,117.5 | 1,690.5 | 1.25× faster |
| empty | 1,024 elements | 151.0 | 120.5 | 1.25× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,603.8 | 4,457.8 | 1.26× faster |
| log | 1,024 elements | 3,645.2 | 2,890.8 | 1.26× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,195.2 | 4,113.2 | 1.26× faster |
| Array method: reshape | 3 elements | 165.3 | 130.3 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,798.7 | 3,727.5 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 127.0 | 98.5 | 1.29× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,877.0 | 1,446.3 | 1.30× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,108.1 | 146,920.4 | 1.30× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,141.4 | 146,410.4 | 1.31× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,781.4 | 146,577.4 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,450.0 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,399.6 | 1,063.7 | 1.32× faster |
| nvarray | 3 elements | 128.0 | 97.2 | 1.32× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 385.7 | 293.0 | 1.32× faster |
| zeros | 1,024 elements | 224.9 | 170.0 | 1.32× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 195,108.9 | 146,628.9 | 1.33× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,144.0 | 2,361.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,117.9 | 141,680.2 | 1.33× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,091.1 | 144,188.2 | 1.34× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,601.9 | 144,409.7 | 1.34× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 267,747.5 | 199,713.6 | 1.34× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,111.7 | 2,318.0 | 1.34× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,776.0 | 198,548.1 | 1.34× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,763.0 | 3,529.2 | 1.35× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,160.6 | 141,552.2 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,400.0 | 1.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 189,995.1 | 140,128.7 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 732.7 | 540.0 | 1.36× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 344.0 | 253.0 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,166.0 | 851.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 192,854.9 | 140,173.7 | 1.38× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 386.5 | 280.5 | 1.38× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,172.2 | 2,300.5 | 1.38× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 40,725.5 | 29,413.5 | 1.38× faster |
| exp | 1,024 elements | 3,261.2 | 2,355.0 | 1.38× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,438.5 | 29,715.0 | 1.39× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 319.5 | 228.5 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 750.0 | 1.40× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,448.1 | 134,602.2 | 1.41× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,862.9 | 134,861.9 | 1.42× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,358.0 | 2,368.2 | 1.42× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,540.2 | 3,185.0 | 1.43× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,667.5 | 2,571.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 699.9 | 1.43× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,163.5 | 2,201.2 | 1.44× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,154.0 | 2,183.0 | 1.44× faster |
| empty | 3 elements | 123.5 | 85.2 | 1.45× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,676.9 | 83,309.9 | 1.45× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 293.0 | 202.0 | 1.45× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 291.5 | 200.8 | 1.45× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,232.8 | 2,223.0 | 1.45× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,974.0 | 4,100.0 | 1.46× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,110.5 | 2,129.5 | 1.46× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,423.5 | 2,329.0 | 1.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,427.0 | 2,306.0 | 1.49× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,263.0 | 2,191.5 | 1.49× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,419.7 | 2,947.5 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| float64 | scalar 3 | 124.3 | 82.8 | 1.50× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 270,441.3 | 179,938.1 | 1.50× faster |
| sqrt | 1,024 elements | 615.5 | 408.5 | 1.51× faster |
| float64 | scalar 1,024 | 125.0 | 82.5 | 1.52× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,695.9 | 125,547.2 | 1.52× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,679.6 | 126,787.9 | 1.52× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,270.0 | 2,787.5 | 1.53× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 123,940.9 | 80,800.9 | 1.53× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,710.8 | 169,772.1 | 1.54× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 281.7 | 182.7 | 1.54× faster |
| log2 | 3 elements | 261.7 | 169.7 | 1.54× faster |
| zeros | 3 elements | 135.6 | 87.7 | 1.55× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 310.0 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,769.9 | 1,124.2 | 1.57× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,031.5 | 1,282.5 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,250.0 | 7,699.5 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,839.8 | 1,155.5 | 1.59× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,317.2 | 2,709.0 | 1.59× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 323.0 | 202.0 | 1.60× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,391.3 | 2,120.0 | 1.60× faster |
| arctan2 | 3 elements | 268.9 | 167.6 | 1.60× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,178.5 | 8,206.0 | 1.61× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 296.8 | 184.0 | 1.61× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,054.7 | 5,589.4 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 7,500.0 | 1.63× faster |
| sin out **Below 2.0×** | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 294.2 | 180.0 | 1.63× faster |
| arcsinh | 3 elements | 268.3 | 164.0 | 1.64× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.0 | 218.8 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 297.5 | 181.8 | 1.64× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,928.7 | 1,175.0 | 1.64× faster |
| nvarray | 1,024 elements | 246.4 | 150.0 | 1.64× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 363.5 | 220.3 | 1.65× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,941.5 | 1,175.5 | 1.65× faster |
| sinh | 3 elements | 254.0 | 153.8 | 1.65× faster |
| iterable | 3 elements | 114.8 | 69.2 | 1.66× faster |
| Array method: copy | 3 elements | 172.4 | 103.6 | 1.66× faster |
| iterable | 1,024 elements | 114.8 | 68.7 | 1.67× faster |
| log10 | 3 elements | 247.3 | 148.0 | 1.67× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,004.2 | 1,198.7 | 1.67× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 286.0 | 170.5 | 1.68× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 289.8 | 172.0 | 1.68× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,636.0 | 2,738.2 | 1.69× faster |
| expm1 | 3 elements | 248.5 | 146.7 | 1.69× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,752.4 | 10,455.2 | 1.70× faster |
| arcsin | 3 elements | 245.0 | 144.0 | 1.70× faster |
| tan | 3 elements | 222.1 | 130.5 | 1.70× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 14,088.5 | 8,275.5 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 723.8 | 425.0 | 1.70× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,328.5 | 2,540.2 | 1.70× faster |
| log1p | 3 elements | 248.0 | 145.5 | 1.70× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 316.0 | 185.2 | 1.71× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,968.0 | 5,254.7 | 1.71× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 313.8 | 183.5 | 1.71× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,352.2 | 2,543.5 | 1.71× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,127.7 | 5,329.3 | 1.71× faster |
| arctan | 3 elements | 245.0 | 143.0 | 1.71× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 4,342.5 | 2,530.5 | 1.72× faster |
| Array method: copy | 1,024 elements | 330.8 | 192.7 | 1.72× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.3 | 200.7 | 1.72× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.5 | 188.5 | 1.72× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 351.5 | 203.5 | 1.73× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 367.0 | 212.3 | 1.73× faster |
| exp | 3 elements | 244.5 | 141.3 | 1.73× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,788.5 | 3,341.7 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 939.4 | 542.2 | 1.73× faster |
| sin | 3 elements | 230.3 | 132.7 | 1.74× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,002.2 | 62,446.0 | 1.75× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 366.3 | 209.7 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 276,429.5 | 158,238.4 | 1.75× faster |
| divide | 1,024 elements | 474.3 | 270.8 | 1.75× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,696.9 | 62,029.5 | 1.75× faster |
| log | 3 elements | 243.3 | 138.7 | 1.75× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,353.5 | 1,911.5 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 4,605.0 | 2,623.7 | 1.76× faster |
| deg2rad | 3 elements | 213.7 | 121.6 | 1.76× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,393.7 | 5,343.0 | 1.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 668.4 | 379.7 | 1.76× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,127.7 | 2,343.0 | 1.76× faster |
| Column-major output: square | 16 × 8, float64, transposed | 334.8 | 189.7 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,781.6 | 4,971.1 | 1.77× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 363.5 | 205.7 | 1.77× faster |
| integer operator.power | 3 elements, int64 | 268.1 | 151.7 | 1.77× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,909.8 | 5,026.2 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,024.7 | 1,141.2 | 1.77× faster |
| Array method: flatten | 1,024 elements | 347.3 | 195.5 | 1.78× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 899.9 | 1.78× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 4,411.2 | 2,480.5 | 1.78× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 279,264.3 | 156,858.6 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 309.8 | 173.8 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 446.2 | 250.1 | 1.78× faster |
| cos | 3 elements | 218.9 | 122.5 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 987.9 | 551.6 | 1.79× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,303.2 | 2,398.2 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,560.9 | 868.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| arccos | 3 elements | 231.0 | 128.3 | 1.80× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 352.8 | 195.8 | 1.80× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 4,153.0 | 2,302.0 | 1.80× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 364.5 | 202.0 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 360.0 | 1.81× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,988.9 | 60,325.5 | 1.81× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,823.2 | 59,082.7 | 1.81× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 355.5 | 196.5 | 1.81× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 358.8 | 198.3 | 1.81× faster |
| radians | 3 elements | 224.0 | 123.7 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,562.9 | 861.7 | 1.81× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 369.0 | 203.0 | 1.82× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 280,970.5 | 154,363.4 | 1.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 672.7 | 369.5 | 1.82× faster |
| Array method: flatten | 3 elements | 185.4 | 101.6 | 1.82× faster |
| Column-major output: less | 16 × 8, float64, transposed | 371.2 | 203.5 | 1.82× faster |
| Column-major output: add | 16 × 8, int64, transposed | 377.5 | 206.7 | 1.83× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 379.5 | 207.5 | 1.83× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 280,777.8 | 153,489.4 | 1.83× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 405,532.2 | 221,543.6 | 1.83× faster |
| Column-major output: add | 16 × 8, float64, transposed | 361.2 | 197.3 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,561.3 | 848.4 | 1.84× faster |
| subtract | 1,024 elements | 445.9 | 242.2 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 684.4 | 371.5 | 1.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 8,400.0 | 1.85× faster |
| degrees | 3 elements | 225.5 | 122.2 | 1.85× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 364.5 | 197.5 | 1.85× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 376.2 | 203.8 | 1.85× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 470.0 | 1.85× faster |
| concatenate | 1,024 elements | 787.7 | 425.3 | 1.85× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 346.0 | 186.7 | 1.85× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,899.1 | 140,230.1 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 673.4 | 362.9 | 1.86× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 370,195.7 | 199,449.1 | 1.86× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,722.8 | 3,620.8 | 1.86× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 259,237.1 | 139,573.9 | 1.86× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 498.3 | 268.3 | 1.86× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 338.7 | 182.2 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 335.3 | 180.3 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 312.5 | 168.0 | 1.86× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,336.2 | 58,234.7 | 1.86× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 264,699.3 | 141,766.4 | 1.87× faster |
| integer less | 1,024 elements, int64 | 411.3 | 219.9 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.3 | 167.3 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,575.8 | 840.6 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 300.0 | 160.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| frombuffer.writable | 3 elements | 203.5 | 108.5 | 1.88× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 407,916.0 | 217,338.6 | 1.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 653.1 | 347.7 | 1.88× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 261,357.1 | 138,519.4 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,257.0 | 4,903.1 | 1.89× faster |
| equal | 1,024 elements | 417.9 | 221.2 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 317.5 | 168.0 | 1.89× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 790.2 | 417.2 | 1.89× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 334.5 | 176.2 | 1.90× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 6,646.0 | 3,496.2 | 1.90× faster |
| array | 3 elements | 220.2 | 115.8 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 505.6 | 265.7 | 1.90× faster |
| integer multiply | 1,024 elements, int64 | 654.7 | 344.0 | 1.90× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 391.8 | 205.7 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 661.3 | 346.9 | 1.91× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 5,899.0 | 3,092.2 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 197.5 | 103.5 | 1.91× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 385.3 | 201.8 | 1.91× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,668.0 | 3,482.7 | 1.91× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 353.3 | 184.5 | 1.91× faster |
| true divide | 1,024 elements | 494.3 | 258.1 | 1.92× faster |
| bitwise xor | 1,024 elements | 507.8 | 265.1 | 1.92× faster |
| integer minimum | 1,024 elements, int64 | 463.0 | 241.6 | 1.92× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,654.7 | 2,428.0 | 1.92× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 375,643.0 | 195,724.4 | 1.92× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 356.5 | 185.7 | 1.92× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,515.5 | 2,352.5 | 1.92× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 370,897.8 | 193,052.4 | 1.92× faster |
| rad2deg | 3 elements | 227.2 | 118.2 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 260.0 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,358.2 | 4,865.2 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 261.4 | 135.7 | 1.93× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,897.0 | 2,542.5 | 1.93× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 340.7 | 176.8 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,745.3 | 5,054.3 | 1.93× faster |
| concatenate | 3 elements | 431.5 | 223.7 | 1.93× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 373.0 | 193.3 | 1.93× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 384.3 | 199.0 | 1.93× faster |
| integer floor divide | 3 elements, int64 | 253.2 | 131.1 | 1.93× faster |
| integer operator.multiply | 1,024 elements, int64 | 677.9 | 350.1 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,835.9 | 5,073.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 355.5 | 183.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 346.0 | 178.0 | 1.94× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,878.5 | 3,021.7 | 1.95× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,806.9 | 1,442.7 | 1.95× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 490.0 | 251.8 | 1.95× faster |
| fmax | 1,024 elements | 477.0 | 245.0 | 1.95× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 418.8 | 215.0 | 1.95× faster |
| integer greater equal | 1,024 elements, int64 | 411.9 | 211.5 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 687.9 | 353.1 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 704.7 | 361.7 | 1.95× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 793.7 | 407.0 | 1.95× faster |
| logical and | 3 elements | 246.0 | 126.1 | 1.95× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 6,278.0 | 3,217.8 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,210.0 | 620.0 | 1.95× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 747.3 | 382.4 | 1.95× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 584.4 | 298.4 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,955.5 | 998.4 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 7,800.0 | 1.96× faster |
| Output reuse: 2D logical and with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 5,783.2 | 2,947.0 | 1.96× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 112,869.9 | 57,484.0 | 1.96× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,312.2 | 1,177.5 | 1.96× faster |
| operator.xor | 1,024 elements | 517.6 | 263.5 | 1.96× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 395.2 | 201.3 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 709.0 | 360.9 | 1.96× faster |
| greater | 1,024 elements | 435.8 | 221.8 | 1.96× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,352.2 | 2,212.7 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 698.8 | 354.7 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 699.6 | 355.1 | 1.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,356.0 | 2,210.7 | 1.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 710.2 | 360.2 | 1.97× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 360.0 | 182.5 | 1.97× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 116,821.5 | 59,204.5 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 542.2 | 274.8 | 1.97× faster |
| multiply | 1,024 elements | 477.0 | 241.5 | 1.97× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 834.7 | 422.5 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 390.5 | 197.3 | 1.98× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 112,234.9 | 56,691.2 | 1.98× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 4,419.2 | 2,231.5 | 1.98× faster |
| add | 1,024 elements | 469.7 | 237.1 | 1.98× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 508.3 | 256.5 | 1.98× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 112,013.9 | 56,528.0 | 1.98× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 830.1 | 418.8 | 1.98× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,962.2 | 989.7 | 1.98× faster |
| Output reuse: 2D logical xor with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 381,580.5 | 192,400.9 | 1.98× faster |
| Output reuse: 2D divide with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 4,754.5 | 2,397.0 | 1.98× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 344,882.7 | 173,768.6 | 1.98× faster |
| column stack | 1,024 elements | 1,857.5 | 935.5 | 1.99× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,691.2 | 2,362.2 | 1.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 673.0 | 338.3 | 1.99× faster |
| greater equal | 1,024 elements | 418.4 | 210.1 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 317.2 | 159.2 | 1.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,016.0 | 1,011.2 | 1.99× faster |
| fmin | 1,024 elements | 489.5 | 245.5 | 1.99× faster |
| abs | 1,024 elements | 394.1 | 197.1 | 2.00× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.5 | 172.3 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 225.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 305.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 867.0 | 433.3 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 873.5 | 436.2 | 2.00× faster |
| Output reuse: square | 512 × 3, float64 | 427.7 | 213.5 | 2.00× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,920.7 | 2,456.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 248.5 | 124.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 538.2 | 268.5 | 2.00× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,524.5 | 2,753.5 | 2.01× faster |
| isinf | 1,024 elements | 390.8 | 194.7 | 2.01× faster |
| isnan | 1,024 elements | 388.2 | 193.5 | 2.01× faster |
| Output reuse: divmod | 8 × 3, float64 | 714.5 | 356.0 | 2.01× faster |
| Output reuse: floor | 512 × 3, float64 | 396.0 | 197.3 | 2.01× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 345.5 | 172.0 | 2.01× faster |
| empty like | 3 elements | 220.5 | 109.7 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 480.2 | 239.0 | 2.01× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,714.0 | 2,345.0 | 2.01× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 350,415.5 | 174,268.6 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 693.0 | 344.5 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 671.1 | 333.6 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 537.5 | 267.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 547.3 | 271.6 | 2.02× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,953.8 | 2,953.7 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 513.3 | 254.6 | 2.02× faster |
| operator.divmod | 3 elements | 573.7 | 284.5 | 2.02× faster |
| sign | 1,024 elements | 717.9 | 355.9 | 2.02× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 345.5 | 171.3 | 2.02× faster |
| less equal | 1,024 elements | 427.0 | 211.6 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 552.0 | 273.4 | 2.02× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,259.0 | 3,100.0 | 2.02× faster |
| pow | 3 elements | 257.7 | 127.7 | 2.02× faster |
| less | 1,024 elements | 446.2 | 220.8 | 2.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,004.9 | 2,968.7 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 637.5 | 314.8 | 2.02× faster |
| Arguments: astype dtype | 8 × 3, float64 | 216.7 | 107.0 | 2.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,717.0 | 2,328.2 | 2.03× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 366.7 | 180.7 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,446.0 | 712.0 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 372.3 | 183.3 | 2.03× faster |
| Output reuse: ceil | 512 × 3, float64 | 393.7 | 193.8 | 2.03× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,413.5 | 2,171.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.6 | 389.8 | 2.03× faster |
| minimum | 1,024 elements | 481.7 | 236.9 | 2.03× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 325.5 | 160.0 | 2.03× faster |
| bitwise or | 1,024 elements | 521.6 | 256.4 | 2.03× faster |
| integer mod | 3 elements, int64 | 248.2 | 121.9 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 488.0 | 239.7 | 2.04× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 390.0 | 191.5 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.4 | 252.0 | 2.04× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,103.0 | 1,032.0 | 2.04× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 350.5 | 172.0 | 2.04× faster |
| absolute | 1,024 elements | 413.3 | 202.7 | 2.04× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,345.1 | 1,149.3 | 2.04× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 406.8 | 199.3 | 2.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,200.0 | 2.04× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,391.2 | 2,149.7 | 2.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,885.5 | 2,391.5 | 2.04× faster |
| square | 1,024 elements | 425.5 | 208.2 | 2.04× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,873.7 | 2,385.0 | 2.04× faster |
| hypot | 3 elements | 245.6 | 120.2 | 2.04× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,992.3 | 2,929.2 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 725.8 | 354.7 | 2.05× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,628.8 | 795.7 | 2.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,638.2 | 2,265.2 | 2.05× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,095.7 | 50,837.5 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,047.7 | 1,000.0 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 547.7 | 267.5 | 2.05× faster |
| integer less equal | 1,024 elements, int64 | 434.5 | 212.0 | 2.05× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 353.2 | 172.3 | 2.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,698.0 | 2,289.7 | 2.05× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 575.0 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 536.0 | 261.0 | 2.05× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,200.9 | 50,720.0 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 707.0 | 344.1 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,949.6 | 948.8 | 2.05× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,463.0 | 711.5 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 435.3 | 211.6 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 482.5 | 234.5 | 2.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.3 | 215.9 | 2.06× faster |
| power | 3 elements | 272.7 | 132.5 | 2.06× faster |
| bitwise and | 1,024 elements | 528.1 | 256.5 | 2.06× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,054.5 | 997.0 | 2.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,663.5 | 2,263.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 675.4 | 327.7 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 480.2 | 233.0 | 2.06× faster |
| Output reuse: rint | 512 × 3, float64 | 387.5 | 188.0 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 676.6 | 328.1 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 688.3 | 333.6 | 2.06× faster |
| integer remainder | 3 elements, int64 | 248.6 | 120.5 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,979.3 | 959.0 | 2.06× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 420.2 | 203.5 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 414.1 | 200.4 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 715.2 | 346.1 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,953.9 | 945.3 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 630.2 | 304.7 | 2.07× faster |
| isinf | 3 elements | 242.5 | 117.3 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 476.7 | 230.5 | 2.07× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,745.7 | 7,602.8 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 515.7 | 248.7 | 2.07× faster |
| Output reuse: divide | 512 × 3, float64 | 669.0 | 322.5 | 2.07× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,148.7 | 2,963.0 | 2.08× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,769.5 | 2,297.7 | 2.08× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,431.3 | 145,202.4 | 2.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 658.6 | 317.2 | 2.08× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 574.2 | 276.2 | 2.08× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 370,432.0 | 178,033.6 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 435.9 | 209.5 | 2.08× faster |
| integer abs | 3 elements, int64 | 213.1 | 102.4 | 2.08× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,026.6 | 2,891.4 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 578.1 | 277.3 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 547.3 | 262.5 | 2.08× faster |
| signbit | 3 elements | 238.3 | 114.2 | 2.09× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 376,569.5 | 180,455.4 | 2.09× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,384.7 | 2,101.0 | 2.09× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,898.1 | 7,608.9 | 2.09× faster |
| bitwise not | 3 elements | 216.3 | 103.5 | 2.09× faster |
| isfinite | 3 elements | 244.0 | 116.8 | 2.09× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,426.0 | 2,117.0 | 2.09× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,266.4 | 48,911.7 | 2.09× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,908.5 | 2,823.0 | 2.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 453.0 | 216.1 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 757.0 | 361.0 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 706.2 | 336.7 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 486.7 | 231.5 | 2.10× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,499.7 | 7,367.9 | 2.10× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,056.7 | 977.2 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 549.0 | 260.5 | 2.11× faster |
| isnan | 3 elements | 244.0 | 115.8 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 674.2 | 319.5 | 2.11× faster |
| Output reuse: abs | 512 × 3, float64 | 427.0 | 202.3 | 2.11× faster |
| right shift | 1,024 elements | 573.6 | 271.5 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,997.3 | 945.3 | 2.11× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 446.5 | 211.3 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 372.3 | 175.8 | 2.12× faster |
| Output reuse: fmax | 512 × 3, float64 | 755.7 | 356.8 | 2.12× faster |
| integer operator.equal | 1,024 elements, int64 | 438.4 | 206.9 | 2.12× faster |
| not equal | 1,024 elements | 451.0 | 212.8 | 2.12× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,600.5 | 2,169.5 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 532.0 | 250.8 | 2.12× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,743.7 | 2,707.2 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 435.2 | 205.1 | 2.12× faster |
| square | 3 elements | 244.7 | 115.3 | 2.12× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 353.8 | 166.5 | 2.12× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,903.7 | 2,777.3 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 266.8 | 2.13× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,337.8 | 140,567.9 | 2.13× faster |
| ceil | 1,024 elements | 410.1 | 192.4 | 2.13× faster |
| trunc | 1,024 elements | 427.2 | 200.5 | 2.13× faster |
| fmin.different | 1,024 elements | 481.2 | 225.7 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,294.0 | 2,483.0 | 2.13× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,590.2 | 5,435.2 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 175.8 | 2.13× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 450.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 671.9 | 314.8 | 2.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 9,500.0 | 2.14× faster |
| minimum | 3 elements | 245.8 | 115.0 | 2.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 302,149.2 | 141,203.9 | 2.14× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,282.8 | 140,684.1 | 2.14× faster |
| Array method: max | 1,024 elements | 482.6 | 225.3 | 2.14× faster |
| maximum | 1,024 elements | 477.8 | 223.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 750.0 | 350.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 490.0 | 2.14× faster |
| floor | 1,024 elements | 398.6 | 185.6 | 2.15× faster |
| isscalar | 3 elements | 568.5 | 264.5 | 2.15× faster |
| ndim | 3 elements | 160.3 | 74.5 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.5 | 307.0 | 2.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 304,599.0 | 141,482.4 | 2.15× faster |
| isscalar | 1,024 elements | 539.0 | 250.2 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,395.8 | 139,001.6 | 2.15× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 705.1 | 327.3 | 2.15× faster |
| Array method: astype | 1,024 elements | 482.1 | 223.7 | 2.16× faster |
| integer maximum | 3 elements, int64 | 238.5 | 110.5 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 698.0 | 323.4 | 2.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,290.0 | 1,060.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 693.8 | 321.1 | 2.16× faster |
| Array method: min | 1,024 elements | 476.1 | 220.4 | 2.16× faster |
| Output reuse: negative | 512 × 3, float64 | 418.7 | 193.7 | 2.16× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,568.0 | 139,524.4 | 2.16× faster |
| Array method: astype | 3 elements | 247.8 | 114.6 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 9,250.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 670.7 | 310.2 | 2.16× faster |
| integer negative | 1,024 elements, int64 | 417.9 | 193.2 | 2.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 344,990.7 | 159,447.9 | 2.16× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,079.5 | 138,181.1 | 2.16× faster |
| signbit | 1,024 elements | 363.2 | 167.7 | 2.17× faster |
| size | 1,024 elements | 198.7 | 91.7 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,800.0 | 2.17× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,732.5 | 138,335.4 | 2.17× faster |
| rint | 3 elements | 234.7 | 108.3 | 2.17× faster |
| ndim | 1,024 elements | 160.5 | 74.0 | 2.17× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,747.7 | 2,650.0 | 2.17× faster |
| Arguments: tobytes order | 8 × 3, float64 | 256.0 | 118.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 241.5 | 111.3 | 2.17× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 404.5 | 186.2 | 2.17× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 301,199.0 | 138,450.4 | 2.18× faster |
| invert | 3 elements | 216.9 | 99.7 | 2.18× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,564.0 | 7,611.7 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.9 | 102.4 | 2.18× faster |
| Arguments: bincount weights | 8 elements | 387.5 | 178.0 | 2.18× faster |
| fromiter | 3 elements | 447.5 | 205.5 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.4 | 260.9 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 665.6 | 305.5 | 2.18× faster |
| Arguments: fromiter count | 8 Python integers | 531.2 | 243.5 | 2.18× faster |
| size | 3 elements | 200.8 | 92.0 | 2.18× faster |
| bitwise invert | 3 elements | 215.3 | 98.6 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.7 | 334.0 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 584.0 | 266.8 | 2.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,879.2 | 137,357.6 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 381.2 | 174.0 | 2.19× faster |
| fabs | 3 elements | 237.0 | 108.0 | 2.19× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.3 | 333.2 | 2.19× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 489.5 | 222.7 | 2.20× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,994.3 | 137,878.6 | 2.20× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 247.2 | 112.5 | 2.20× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,370.0 | 157,039.1 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 701.2 | 318.7 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 284,298.8 | 129,118.1 | 2.20× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 590.0 | 2.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,602.5 | 21,144.0 | 2.20× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,855.2 | 9,456.2 | 2.21× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,777.4 | 2,619.2 | 2.21× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,951.2 | 6,776.2 | 2.21× faster |
| integer operator.less | 1,024 elements, int64 | 451.8 | 204.7 | 2.21× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,015.7 | 3,178.5 | 2.21× faster |
| negative | 1,024 elements | 426.8 | 193.2 | 2.21× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 327,261.0 | 148,071.1 | 2.21× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,427.4 | 48,132.2 | 2.21× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,262.9 | 1,927.8 | 2.21× faster |
| sign | 3 elements | 221.3 | 100.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 501.8 | 226.6 | 2.21× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,054.4 | 49,248.2 | 2.21× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,016.8 | 126,867.4 | 2.22× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,041.5 | 921.5 | 2.22× faster |
| integer positive | 3 elements, int64 | 212.2 | 95.8 | 2.22× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,064.0 | 931.0 | 2.22× faster |
| Output reuse: less | 512 × 3, float64 | 527.3 | 237.5 | 2.22× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 360.0 | 2.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 531.2 | 239.0 | 2.22× faster |
| logical not | 3 elements | 232.3 | 104.4 | 2.22× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 1,983.2 | 891.2 | 2.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 251.6 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 734.4 | 329.7 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.1 | 267.2 | 2.23× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 286,434.5 | 128,381.6 | 2.23× faster |
| sqrt | 3 elements | 211.6 | 94.8 | 2.23× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 245.0 | 109.7 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,300.0 | 2.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 530.5 | 237.5 | 2.23× faster |
| integer not equal | 1,024 elements, int64 | 467.0 | 209.0 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 742.2 | 332.0 | 2.24× faster |
| integer absolute | 3 elements, int64 | 222.0 | 99.3 | 2.24× faster |
| Output reuse: add | 1,024 elements, packed float64 | 425.0 | 190.0 | 2.24× faster |
| maximum | 3 elements | 257.2 | 114.9 | 2.24× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,020.6 | 7,153.8 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 664.8 | 296.9 | 2.24× faster |
| Array protocol: unpickle | 3 int64 elements | 2,444.5 | 1,091.4 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 534.7 | 238.8 | 2.24× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 454,435.9 | 202,887.8 | 2.24× faster |
| Output reuse: equal | 512 × 3, float64 | 535.8 | 239.0 | 2.24× faster |
| operator.divmod | 1,024 elements | 1,931.7 | 860.9 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 9,700.0 | 2.25× faster |
| logical or | 1,024 elements | 762.2 | 339.1 | 2.25× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,229.7 | 4,105.6 | 2.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,302.0 | 126,201.1 | 2.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,947.8 | 123,801.1 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 611.8 | 271.5 | 2.25× faster |
| Output reuse: isinf | 512 × 3, float64 | 382.5 | 169.7 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,850.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 4,900.0 | 2.26× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,890.1 | 3,940.7 | 2.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 692.2 | 306.3 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 383.2 | 169.5 | 2.26× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,049.8 | 906.8 | 2.26× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 281,763.8 | 124,639.1 | 2.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| integer negative | 3 elements, int64 | 225.8 | 99.8 | 2.26× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,671.5 | 1,622.5 | 2.26× faster |
| Output reuse: vecdot | 8 × 3, float64 | 482.7 | 213.3 | 2.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,230.0 | 985.0 | 2.26× faster |
| Output reuse: add | 512 × 3, float64 | 604.5 | 267.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 540.6 | 238.7 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,170.3 | 957.4 | 2.27× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 571.5 | 252.0 | 2.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,076.0 | 125,665.4 | 2.27× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 246.7 | 108.7 | 2.27× faster |
| rint | 1,024 elements | 432.0 | 190.2 | 2.27× faster |
| logical and | 1,024 elements | 768.8 | 338.4 | 2.27× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,379.0 | 124,671.9 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 236.7 | 2.27× faster |
| left shift | 1,024 elements | 570.7 | 250.9 | 2.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 380.5 | 167.3 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 581.2 | 255.5 | 2.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.0 | 98.0 | 2.28× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 259.5 | 114.0 | 2.28× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,236.3 | 4,925.2 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 593.2 | 260.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 530.5 | 232.4 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 677.7 | 296.9 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,049.5 | 4,400.0 | 2.28× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 288,524.3 | 126,301.4 | 2.28× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,871.1 | 1,694.0 | 2.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 530.5 | 232.0 | 2.29× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 511.7 | 223.8 | 2.29× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,728.0 | 1,629.7 | 2.29× faster |
| Output reuse: radians | 8 × 3, float64 | 220.2 | 96.3 | 2.29× faster |
| operator.floordiv | 3 elements | 274.9 | 120.1 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 764.1 | 333.6 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.2 | 233.6 | 2.29× faster |
| operator.right shift | 1,024 elements | 615.4 | 268.4 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,158.2 | 941.0 | 2.29× faster |
| column stack | 3 elements | 1,230.5 | 536.5 | 2.29× faster |
| trunc | 3 elements | 243.7 | 106.3 | 2.29× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,697.8 | 123,209.7 | 2.29× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,912.6 | 2,576.7 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 566.8 | 246.9 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 640.0 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.2 | 232.8 | 2.30× faster |
| positive | 3 elements | 219.7 | 95.5 | 2.30× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,660.8 | 122,902.2 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 682.8 | 296.9 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.8 | 891.0 | 2.30× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 803.5 | 348.7 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 603.9 | 261.7 | 2.31× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,928.5 | 6,469.2 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,850.0 | 4,700.0 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 735.9 | 318.8 | 2.31× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 545.0 | 236.0 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.9 | 232.0 | 2.31× faster |
| floor | 3 elements | 218.7 | 94.7 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 730.1 | 316.0 | 2.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,955.0 | 121,493.9 | 2.31× faster |
| abs | 3 elements | 224.5 | 97.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 218.8 | 94.5 | 2.31× faster |
| isfinite | 1,024 elements | 411.8 | 177.8 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 738.7 | 318.7 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 681.6 | 293.7 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,350.0 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 573.4 | 246.9 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 216.6 | 93.2 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 528.5 | 227.3 | 2.32× faster |
| Output reuse: clip | 512 × 3, float64 | 1,747.0 | 751.2 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 668.7 | 287.5 | 2.33× faster |
| Output reuse: floor divide | 8 × 3, float64 | 450.7 | 193.8 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 531.2 | 228.1 | 2.33× faster |
| Output reuse: concatenate | 8 × 3, float64 | 495.7 | 212.8 | 2.33× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,840.7 | 1,646.8 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 607.7 | 260.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 371,655.0 | 159,188.6 | 2.33× faster |
| result type | 3 elements | 164.5 | 70.4 | 2.34× faster |
| operator.left shift | 1,024 elements | 582.0 | 249.0 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 235.9 | 2.34× faster |
| reshape | 1,024 elements | 522.5 | 223.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 12,050.0 | 5,150.0 | 2.34× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 726.3 | 310.2 | 2.34× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,031.7 | 2,573.3 | 2.34× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,220.0 | 2.34× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 493,424.6 | 210,471.1 | 2.34× faster |
| copysign | 1,024 elements | 760.5 | 324.3 | 2.35× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,828.0 | 1,631.6 | 2.35× faster |
| integer divmod | 1,024 elements, int64 | 1,955.9 | 833.5 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 775.8 | 330.5 | 2.35× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,969.9 | 2,541.9 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 431.2 | 183.6 | 2.35× faster |
| fmax | 3 elements | 269.3 | 114.5 | 2.35× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,152.7 | 6,434.7 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 719.9 | 305.5 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 584.4 | 247.7 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,742.2 | 737.9 | 2.36× faster |
| integer operator.negative | 3 elements, int64 | 230.2 | 97.4 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.1 | 237.9 | 2.36× faster |
| absolute | 3 elements | 234.2 | 99.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.6 | 243.7 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 759.0 | 320.3 | 2.37× faster |
| negative | 3 elements | 229.4 | 96.8 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 646.5 | 272.7 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,216.4 | 934.4 | 2.37× faster |
| copysign | 3 elements | 261.0 | 110.0 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 539.5 | 227.3 | 2.37× faster |
| add | 3 elements | 254.5 | 107.1 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 569.9 | 239.8 | 2.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 650.0 | 273.2 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 527.2 | 221.5 | 2.38× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,712.5 | 3,234.7 | 2.38× faster |
| integer positive | 1,024 elements, int64 | 457.6 | 191.9 | 2.39× faster |
| integer abs | 1,024 elements, int64 | 458.2 | 192.1 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 439.8 | 184.4 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,050.5 | 440.3 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 947.3 | 396.9 | 2.39× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,121.7 | 2,564.8 | 2.39× faster |
| logical or | 3 elements | 258.7 | 108.3 | 2.39× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,400.4 | 1,423.5 | 2.39× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,982.5 | 5,432.5 | 2.39× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,437.3 | 2,692.5 | 2.39× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,965.2 | 2,491.5 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 550.0 | 229.7 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,800.0 | 2.40× faster |
| ceil | 3 elements | 217.7 | 90.8 | 2.40× faster |
| result type | 1,024 elements | 164.7 | 68.6 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| frombuffer | 1,024 elements | 230.0 | 95.8 | 2.40× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,508.2 | 1,460.5 | 2.40× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,743.7 | 1,141.7 | 2.40× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,968.2 | 818.7 | 2.40× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,119.8 | 881.7 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 222.6 | 92.6 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 5,400.0 | 2.41× faster |
| multiply | 3 elements | 242.9 | 100.8 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 638.7 | 264.8 | 2.41× faster |
| fmin | 3 elements | 267.2 | 110.7 | 2.41× faster |
| arange | 3 elements | 281.5 | 116.6 | 2.41× faster |
| integer not equal | 3 elements, int64 | 243.1 | 100.7 | 2.41× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,762.0 | 3,629.2 | 2.41× faster |
| integer pow | 3 elements, int64 | 255.1 | 105.6 | 2.41× faster |
| Output reuse: signbit | 512 × 3, float64 | 346.0 | 143.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.4 | 946.9 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.5 | 269.5 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,294.5 | 946.1 | 2.43× faster |
| atleast 1d | 3 elements | 229.2 | 94.5 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 445.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| atleast 2d | 3 elements | 416.0 | 171.3 | 2.43× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,953.7 | 2,449.6 | 2.43× faster |
| floor divide | 3 elements | 248.8 | 102.3 | 2.43× faster |
| unravel index | 3 elements | 529.8 | 217.8 | 2.43× faster |
| atleast 2d | 1,024 elements | 412.5 | 169.5 | 2.43× faster |
| invert | 1,024 elements | 468.1 | 192.1 | 2.44× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 144,655.9 | 59,319.7 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 550.8 | 225.8 | 2.44× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 510.5 | 209.2 | 2.44× faster |
| divmod | 1,024 elements | 5,256.0 | 2,154.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 638.7 | 261.7 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,219.3 | 499.5 | 2.44× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 145,509.4 | 59,588.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 696.5 | 285.2 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 647.7 | 264.8 | 2.45× faster |
| Output reuse: not equal | 512 × 3, float64 | 584.5 | 239.0 | 2.45× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,374.2 | 2,605.2 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 673.8 | 275.4 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 615.6 | 251.6 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 930.0 | 380.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,230.0 | 3,770.5 | 2.45× faster |
| empty like | 1,024 elements | 287.8 | 117.5 | 2.45× faster |
| integer power | 3 elements, int64 | 247.0 | 100.7 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.0 | 235.2 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 665.2 | 271.1 | 2.45× faster |
| bitwise not | 1,024 elements | 472.4 | 192.5 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.9 | 277.3 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 534.4 | 217.6 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 646.9 | 263.3 | 2.46× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,980.1 | 3,653.2 | 2.46× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,046.5 | 4,490.0 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,401.6 | 975.8 | 2.46× faster |
| frombuffer | 3 elements | 232.0 | 94.3 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 5,400.0 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 237.2 | 96.3 | 2.46× faster |
| integer operator.absolute | 3 elements, int64 | 235.7 | 95.6 | 2.46× faster |
| integer absolute | 1,024 elements, int64 | 477.2 | 193.2 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,221.5 | 899.2 | 2.47× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,910.0 | 3,605.2 | 2.47× faster |
| logical xor | 3 elements | 257.7 | 104.2 | 2.47× faster |
| 3D vector unary plus | pre-existing rows | 243.8 | 98.6 | 2.47× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 870.2 | 351.5 | 2.48× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,760.0 | 9,583.0 | 2.48× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 108,613.0 | 43,786.7 | 2.48× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 640.6 | 258.2 | 2.48× faster |
| round.decimals | 3 elements | 1,595.2 | 642.7 | 2.48× faster |
| Array protocol: pickle | 3 int64 elements | 3,920.0 | 1,578.5 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 784.0 | 315.6 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,490.2 | 1,002.3 | 2.48× faster |
| true divide | 3 elements | 241.7 | 97.3 | 2.48× faster |
| bincount | 3 elements | 266.5 | 107.3 | 2.48× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,804.0 | 1,931.5 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 282.9 | 113.7 | 2.49× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,118.7 | 4,467.5 | 2.49× faster |
| nanmax | 1,024 elements, finite/NaN | 1,812.2 | 727.5 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 471.1 | 189.1 | 2.49× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,275.0 | 1,314.5 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 617.2 | 247.7 | 2.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,182.4 | 1,277.0 | 2.49× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,580.2 | 1,436.5 | 2.49× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,889.9 | 3,561.5 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 661.3 | 264.8 | 2.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 473.2 | 189.5 | 2.50× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,785.7 | 3,516.1 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,183.7 | 873.5 | 2.50× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,761.9 | 3,502.4 | 2.50× faster |
| nanmin | 1,024 elements, finite/NaN | 1,823.0 | 728.5 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.8 | 160.2 | 2.50× faster |
| bool | scalar 3 | 185.3 | 74.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.1 | 228.1 | 2.50× faster |
| diag | 32 elements | 1,062.2 | 424.2 | 2.50× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 14,260.7 | 5,690.0 | 2.51× faster |
| operator.floordiv | 1,024 elements | 1,228.4 | 490.1 | 2.51× faster |
| 3D vector negation | pre-existing rows | 241.3 | 96.3 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,530.5 | 1,009.4 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.8 | 953.1 | 2.51× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,607.8 | 2,634.6 | 2.51× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,349.5 | 2,530.6 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 686.3 | 273.4 | 2.51× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 109,321.7 | 43,549.5 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 443.3 | 176.5 | 2.51× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 386.0 | 153.5 | 2.51× faster |
| bool | scalar 1,024 | 185.5 | 73.7 | 2.52× faster |
| integer greater | 3 elements, int64 | 251.8 | 100.0 | 2.52× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,694.2 | 2,659.2 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,392.2 | 949.6 | 2.52× faster |
| divide | 3 elements | 238.4 | 94.6 | 2.52× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 512.5 | 203.2 | 2.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 908.6 | 360.2 | 2.52× faster |
| integer operator.not equal | 1,024 elements, int64 | 548.2 | 217.3 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,950.8 | 772.7 | 2.52× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 400.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 430.1 | 170.3 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,746.5 | 1,087.5 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,404.3 | 950.8 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 405.1 | 160.2 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 614.8 | 243.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 4,700.0 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 619.5 | 244.5 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 647.3 | 255.5 | 2.53× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,788.9 | 43,323.2 | 2.53× faster |
| subtract | 3 elements | 254.7 | 100.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,800.0 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 692.2 | 272.3 | 2.54× faster |
| around.decimals | 3 elements | 1,602.7 | 630.0 | 2.54× faster |
| Output reuse: minimum | 512 × 3, float64 | 759.7 | 298.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,272.7 | 892.0 | 2.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 761.0 | 298.5 | 2.55× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,969.9 | 3,516.4 | 2.55× faster |
| integer less equal | 3 elements, int64 | 255.6 | 100.1 | 2.55× faster |
| integer less | 3 elements, int64 | 245.3 | 96.1 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.5 | 240.6 | 2.55× faster |
| shape | 1,024 elements | 183.2 | 71.7 | 2.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,733.0 | 1,070.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,076.2 | 811.7 | 2.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 392.8 | 153.5 | 2.56× faster |
| integer greater equal | 3 elements, int64 | 258.3 | 100.9 | 2.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,290.2 | 1,285.2 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 691.4 | 269.9 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.4 | 220.3 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,082.4 | 811.7 | 2.57× faster |
| integer equal | 3 elements, int64 | 259.6 | 101.2 | 2.57× faster |
| Array method: max | 3 elements | 360.6 | 140.5 | 2.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 225.2 | 87.8 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 7,085.0 | 2,760.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,450.0 | 2,900.0 | 2.57× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,537.2 | 2,544.3 | 2.57× faster |
| bitwise xor | 3 elements | 240.5 | 93.6 | 2.57× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,866.4 | 41,528.0 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 590.2 | 229.3 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 682.0 | 264.8 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,715.6 | 665.6 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.0 | 219.5 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,454.7 | 952.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 684.0 | 265.2 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,992.6 | 772.7 | 2.58× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,289.9 | 2,438.7 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 534.0 | 207.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 5,000.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.0 | 242.6 | 2.58× faster |
| unravel index | 1,024 elements | 1,898.8 | 734.5 | 2.59× faster |
| integer operator.positive | 3 elements, int64 | 243.5 | 94.2 | 2.59× faster |
| copy | 1,024 elements | 507.7 | 196.3 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 722.3 | 278.9 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 668.0 | 257.8 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,330.0 | 1,670.0 | 2.59× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,887.7 | 3,427.5 | 2.59× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.3 | 239.1 | 2.59× faster |
| bitwise invert | 1,024 elements | 479.3 | 184.6 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,451.6 | 943.7 | 2.60× faster |
| shape | 3 elements | 185.7 | 71.5 | 2.60× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,314.6 | 2,430.4 | 2.60× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,980.7 | 3,455.6 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,007.0 | 771.9 | 2.60× faster |
| greater equal | 3 elements | 247.1 | 95.0 | 2.60× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,941.7 | 3,436.0 | 2.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 646.9 | 248.4 | 2.60× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 244.0 | 93.7 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,468.8 | 947.3 | 2.61× faster |
| not equal | 3 elements | 258.4 | 99.1 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 539.8 | 207.0 | 2.61× faster |
| bitwise or | 3 elements | 241.4 | 92.5 | 2.61× faster |
| round.decimals | 1,024 elements | 2,277.2 | 872.2 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.9 | 208.6 | 2.61× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,931.2 | 3,418.2 | 2.61× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,610.2 | 998.8 | 2.61× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,959.7 | 42,431.5 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 542.6 | 207.4 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.3 | 218.0 | 2.62× faster |
| equal | 3 elements | 246.1 | 94.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,359.8 | 900.8 | 2.62× faster |
| Output reuse: square | 8 × 3, float64 | 214.3 | 81.7 | 2.62× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,626.9 | 41,029.7 | 2.62× faster |
| 2D vector negation | pre-existing rows | 238.4 | 90.8 | 2.63× faster |
| greater | 3 elements | 247.0 | 94.1 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.4 | 240.6 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 659.4 | 250.8 | 2.63× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,251.0 | 3,134.0 | 2.63× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,584.0 | 2,880.5 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 210.9 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 578.1 | 219.5 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 3,700.0 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 239.8 | 2.64× faster |
| Arguments: reshape copy | 8 × 3, float64 | 728.8 | 276.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,297.7 | 871.5 | 2.64× faster |
| diag | 3 elements | 811.2 | 307.5 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 644.5 | 244.1 | 2.64× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,825.7 | 40,814.7 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,255.8 | 853.5 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 207.0 | 2.65× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,951.9 | 3,383.7 | 2.65× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,193.7 | 38,619.7 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 578.9 | 218.8 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,614.4 | 2,494.0 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,950.0 | 4,500.0 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,382.0 | 896.1 | 2.66× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,968.2 | 3,372.7 | 2.66× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,105.2 | 40,650.2 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 673.4 | 253.1 | 2.66× faster |
| integer operator.invert | 1,024 elements, int64 | 477.5 | 179.4 | 2.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,260.0 | 4,980.0 | 2.66× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,901.8 | 3,343.2 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,450.0 | 4,300.0 | 2.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,060.0 | 5,280.0 | 2.66× faster |
| ones | 1,024 elements | 781.3 | 293.4 | 2.66× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 899.9 | 2.67× faster |
| remainder | 3 elements | 262.3 | 98.3 | 2.67× faster |
| integer add | 3 elements, int64 | 252.7 | 94.6 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 4,150.0 | 2.67× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 498.3 | 186.2 | 2.68× faster |
| full | 1,024 elements | 803.2 | 300.2 | 2.68× faster |
| Output reuse: sign | 8 × 3, float64 | 217.5 | 81.3 | 2.68× faster |
| reshape | 3 elements | 545.5 | 203.8 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.4 | 952.3 | 2.68× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,974.0 | 737.0 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.4 | 227.3 | 2.68× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 524.8 | 195.8 | 2.68× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,562.3 | 2,447.6 | 2.68× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,553.2 | 2,443.9 | 2.68× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,124.0 | 792.0 | 2.68× faster |
| floor divide | 1,024 elements | 4,896.7 | 1,825.1 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,063.7 | 769.1 | 2.68× faster |
| Array method: all | 1,024 elements | 837.7 | 312.2 | 2.68× faster |
| right shift | 3 elements | 240.6 | 89.5 | 2.69× faster |
| diagonal | 32 × 32 | 540.0 | 200.7 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 676.9 | 251.2 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 680.9 | 252.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,700.0 | 2.70× faster |
| diagonal | 1 × 3 | 538.0 | 199.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,500.4 | 924.6 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.9 | 241.8 | 2.70× faster |
| 3D vector addition | pre-existing rows | 265.0 | 97.7 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.4 | 239.1 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,350.0 | 2.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.5 | 75.0 | 2.71× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,455.0 | 904.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,500.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,519.9 | 927.3 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 686.3 | 252.3 | 2.72× faster |
| Output reuse: invert | 512 × 3, int64 | 498.5 | 183.0 | 2.72× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 400.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,005.8 | 736.0 | 2.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.0 | 222.7 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,369.5 | 868.8 | 2.73× faster |
| eye | 32 × 32 | 1,100.0 | 402.8 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 4,100.0 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.1 | 239.1 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,462.5 | 900.4 | 2.73× faster |
| integer subtract | 3 elements, int64 | 246.7 | 90.1 | 2.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,269.5 | 463.2 | 2.74× faster |
| left shift | 3 elements | 258.6 | 94.3 | 2.74× faster |
| integer operator.not equal | 3 elements, int64 | 263.4 | 96.0 | 2.74× faster |
| bitwise and | 3 elements | 253.2 | 92.2 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.4 | 233.6 | 2.75× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,792.7 | 5,382.5 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.8 | 236.7 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 646.9 | 235.2 | 2.75× faster |
| Arguments: interp period | 512 elements | 9,515.0 | 3,455.0 | 2.75× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,522.0 | 2,728.5 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,453.1 | 889.5 | 2.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 745.5 | 270.3 | 2.76× faster |
| full like | 1,024 elements | 910.8 | 330.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,419.5 | 876.6 | 2.76× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,656.0 | 3,135.6 | 2.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 626.2 | 226.6 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 850.0 | 2.76× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 103,450.9 | 37,397.7 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 237.5 | 2.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.2 | 137.9 | 2.77× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,859.0 | 1,752.7 | 2.77× faster |
| eye | 2 × 2 | 786.8 | 283.5 | 2.78× faster |
| less equal | 3 elements | 258.9 | 93.3 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,465.6 | 888.3 | 2.78× faster |
| nonzero | 3 elements | 424.7 | 153.0 | 2.78× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,087.0 | 751.8 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 702.2 | 252.8 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 438.7 | 157.8 | 2.78× faster |
| transpose | 1 × 3 | 332.2 | 119.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 726.5 | 260.7 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 649.2 | 232.8 | 2.79× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,573.5 | 6,301.7 | 2.79× faster |
| integer operator.less | 3 elements, int64 | 266.2 | 95.4 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,688.0 | 604.5 | 2.79× faster |
| mod | 3 elements | 263.4 | 94.3 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.3 | 246.1 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| flip | 1,024 elements | 346.0 | 123.5 | 2.80× faster |
| flip | 3 elements | 344.8 | 122.8 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,683.2 | 955.1 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.1 | 899.6 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 2,700.0 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.3 | 897.7 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.5 | 217.2 | 2.82× faster |
| around.decimals | 1,024 elements | 2,431.5 | 862.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,173.0 | 770.3 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,699.5 | 4,500.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,507.0 | 3,367.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 4,000.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.7 | 898.4 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 646.9 | 228.9 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,400.0 | 5,800.0 | 2.83× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 311.3 | 110.0 | 2.83× faster |
| Array method: min | 3 elements | 380.9 | 134.6 | 2.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.3 | 94.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| less | 3 elements | 267.0 | 94.2 | 2.83× faster |
| Output reuse: floor | 8 × 3, float64 | 211.3 | 74.5 | 2.84× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,241.4 | 3,956.9 | 2.84× faster |
| count nonzero | 3 elements | 228.0 | 80.3 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,581.6 | 908.6 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,718.4 | 956.3 | 2.84× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,163.8 | 760.8 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 4,500.0 | 2.84× faster |
| vstack | 1,024 elements | 1,775.2 | 624.0 | 2.84× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,772.7 | 974.2 | 2.85× faster |
| transpose | 16 × 64 | 371.7 | 130.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,960.2 | 687.7 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,249.5 | 5,700.0 | 2.85× faster |
| interp.periodic | 1,024 elements | 24,952.2 | 8,751.5 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,882.0 | 659.8 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 4,100.0 | 2.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,021.2 | 1,409.0 | 2.85× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 1,993.3 | 698.2 | 2.85× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 109,192.2 | 38,239.7 | 2.86× faster |
| outer | 1,024 elements | 6,508.5 | 2,278.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,200.0 | 4,970.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.5 | 92.2 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,507.8 | 876.2 | 2.86× faster |
| 3D vector subtraction | pre-existing rows | 280.1 | 97.8 | 2.86× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,351.9 | 36,447.0 | 2.86× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,235.0 | 430.0 | 2.87× faster |
| 2D vector subtraction | pre-existing rows | 266.0 | 92.6 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 5,600.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,607.4 | 37,063.7 | 2.88× faster |
| fmin.different | 3 elements | 251.3 | 87.3 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,191.8 | 760.9 | 2.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.3 | 73.2 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 5,200.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 899.9 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.4 | 898.4 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,339.4 | 1,842.4 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,000.0 | 2.90× faster |
| Output reuse: invert | 8 × 3, int64 | 207.5 | 71.5 | 2.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 670.0 | 2.90× faster |
| arange | 1,024 elements | 622.1 | 214.2 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,886.3 | 648.4 | 2.91× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,943.2 | 667.7 | 2.91× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.2 | 70.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,418.7 | 36,517.0 | 2.91× faster |
| Arguments: bincount weights | 512 elements | 1,020.0 | 350.0 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,105.3 | 722.2 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: abs | 8 × 3, float64 | 222.0 | 76.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 267.4 | 91.5 | 2.92× faster |
| integer multiply | 3 elements, int64 | 261.4 | 89.4 | 2.92× faster |
| 2D vector addition | pre-existing rows | 267.9 | 91.6 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,400.0 | 2.93× faster |
| Output reuse: rint | 8 × 3, float64 | 202.0 | 69.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 4,200.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 215.3 | 73.5 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 265.4 | 90.6 | 2.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,567.2 | 876.2 | 2.93× faster |
| Output reuse: copysign | 512 × 3, float64 | 977.5 | 333.5 | 2.93× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,448.5 | 1,516.7 | 2.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.8 | 90.6 | 2.93× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 573.4 | 195.3 | 2.94× faster |
| Output reuse: negative | 8 × 3, float64 | 222.0 | 75.5 | 2.94× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 395.5 | 134.5 | 2.94× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,011.5 | 684.0 | 2.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,961.2 | 666.0 | 2.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 732.8 | 248.4 | 2.95× faster |
| Arguments: take clip | 512 × 3, float64 | 1,950.0 | 660.0 | 2.95× faster |
| operator.left shift | 3 elements | 266.0 | 90.0 | 2.95× faster |
| Output reuse: isfinite | 8 × 3, float64 | 213.5 | 72.2 | 2.96× faster |
| Array method: any | 3 elements | 720.7 | 243.7 | 2.96× faster |
| integer operator.less equal | 3 elements, int64 | 267.3 | 90.4 | 2.96× faster |
| sort | 3 elements, non-monotonic | 596.0 | 201.5 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,994.2 | 6,418.6 | 2.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,345.0 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,050.0 | 4,400.0 | 2.97× faster |
| int64 | scalar 1,024 | 213.8 | 72.0 | 2.97× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,932.7 | 1,321.5 | 2.98× faster |
| 3D vector component-wise division | pre-existing rows | 263.4 | 88.4 | 2.98× faster |
| Array method: prod | 3 elements | 442.7 | 148.5 | 2.98× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,657.0 | 4,914.5 | 2.98× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,238.7 | 4,099.6 | 2.99× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,402.7 | 801.7 | 3.00× faster |
| frombuffer.offset | 3 elements | 424.3 | 141.5 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 4,200.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 4,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 3,500.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 208.5 | 69.5 | 3.00× faster |
| int64 | scalar 3 | 216.8 | 72.2 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 210.3 | 70.0 | 3.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,601.4 | 532.7 | 3.01× faster |
| intp | scalar 1,024 | 217.2 | 72.3 | 3.01× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,658.5 | 1,548.8 | 3.01× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,323.4 | 772.3 | 3.01× faster |
| squeeze | 1 × 3 | 244.5 | 81.2 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,322.3 | 771.1 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,650.0 | 4,200.0 | 3.01× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,429.8 | 6,450.9 | 3.01× faster |
| integer operator.add | 3 elements, int64 | 275.4 | 91.4 | 3.01× faster |
| integer pow | 1,024 elements, int64 | 1,577.1 | 523.5 | 3.01× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,021.2 | 36,516.2 | 3.01× faster |
| fliplr | 3 elements | 285.5 | 94.7 | 3.01× faster |
| frombuffer.offset | 1,024 elements | 423.5 | 140.5 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,323.0 | 770.3 | 3.02× faster |
| normalize | 1,024 elements | 1,940.4 | 642.9 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 390.5 | 129.3 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,765.6 | 583.6 | 3.03× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,234.5 | 6,022.5 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| operator.xor | 3 elements | 263.4 | 86.9 | 3.03× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,789.5 | 4,876.7 | 3.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 642.6 | 211.7 | 3.04× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,548.0 | 1,168.7 | 3.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,133.0 | 701.7 | 3.04× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,048.7 | 674.0 | 3.04× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 377.7 | 124.3 | 3.04× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,090.0 | 1,016.0 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,344.1 | 770.3 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,350.0 | 3.04× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,342.2 | 1,097.5 | 3.05× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,063.5 | 15,772.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,802.0 | 919.1 | 3.05× faster |
| copy | 3 elements | 315.8 | 103.5 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.8 | 768.0 | 3.05× faster |
| fliplr | 1,024 elements | 305.2 | 100.0 | 3.05× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,241.2 | 2,699.7 | 3.05× faster |
| Output reuse: positive | 8 × 3, float64 | 223.0 | 73.0 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,348.8 | 768.0 | 3.06× faster |
| logical not | 1,024 elements | 678.1 | 221.5 | 3.06× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 413.2 | 135.0 | 3.06× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,261.5 | 1,064.7 | 3.06× faster |
| intp | scalar 3 | 217.7 | 71.0 | 3.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 709.8 | 230.9 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 2,000.0 | 3.08× faster |
| integer operator.greater | 3 elements, int64 | 280.6 | 91.2 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 342.7 | 111.2 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,824.2 | 916.4 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.8 | 86.4 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 729.7 | 236.3 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 550.0 | 3.09× faster |
| logical xor | 1,024 elements | 863.7 | 279.3 | 3.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 408.3 | 132.0 | 3.09× faster |
| operator.right shift | 3 elements | 267.7 | 86.5 | 3.09× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,086.2 | 1,643.2 | 3.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,684.2 | 1,512.2 | 3.10× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,495.3 | 482.3 | 3.10× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,324.9 | 1,716.7 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,450.0 | 3.10× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 535.9 | 172.7 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,412.2 | 454.5 | 3.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 682.4 | 219.5 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,964.5 | 629.7 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,800.0 | 3.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,994.9 | 638.3 | 3.13× faster |
| integer operator.subtract | 3 elements, int64 | 274.5 | 87.7 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,139.2 | 1,639.6 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,249.2 | 717.6 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 912.0 | 290.5 | 3.14× faster |
| matmul | 3 elements | 477.0 | 151.9 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,890.2 | 601.6 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,911.7 | 926.6 | 3.14× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,226.8 | 1,663.2 | 3.14× faster |
| count nonzero | 1,024 elements | 512.2 | 163.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,055.2 | 653.3 | 3.15× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,932.7 | 614.2 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,112.1 | 668.0 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,660.5 | 841.4 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,150.0 | 3.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 341.7 | 108.0 | 3.16× faster |
| fromiter | 1,024 elements | 13,493.0 | 4,262.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,145.8 | 677.2 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 599.5 | 3.17× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,174.3 | 94,346.4 | 3.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 694.5 | 218.8 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,193.4 | 689.8 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,291.5 | 1,033.5 | 3.18× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,311.2 | 1,038.8 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 548.4 | 171.9 | 3.19× faster |
| ix | 1,024 elements | 1,631.0 | 510.9 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,322.3 | 727.0 | 3.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,050.0 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,340.8 | 419.5 | 3.20× faster |
| integer remainder | 1,024 elements, int64 | 1,649.7 | 516.2 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,145.0 | 670.0 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 466.2 | 145.5 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,955.1 | 609.4 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,114.4 | 657.8 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 675.0 | 3.21× faster |
| integer power | 1,024 elements, int64 | 1,580.6 | 491.5 | 3.22× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 306,189.6 | 95,179.7 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 3,249.9 | 1,010.0 | 3.22× faster |
| positive | 1,024 elements | 619.3 | 192.4 | 3.22× faster |
| array equiv | 1,024 elements | 1,350.0 | 419.2 | 3.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,069.5 | 642.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,379.7 | 1,048.7 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 709.4 | 219.1 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,918.8 | 592.5 | 3.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,987.1 | 921.9 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,920.3 | 900.4 | 3.24× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,994.0 | 1,539.5 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,900.0 | 3.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,005.5 | 925.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 551.2 | 169.5 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 690.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,943.7 | 902.3 | 3.26× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 540.6 | 165.6 | 3.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.5 | 360.0 | 3.27× faster |
| trace | 32 × 32 | 774.3 | 237.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,011.3 | 615.6 | 3.27× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,436.5 | 3,193.5 | 3.27× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,414.6 | 432.6 | 3.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,864.1 | 875.4 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,901.2 | 3,635.5 | 3.27× faster |
| random.randint | 1,024 elements | 9,255.0 | 2,824.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 18,453.0 | 5,626.7 | 3.28× faster |
| integer operator.multiply | 3 elements, int64 | 285.4 | 87.0 | 3.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,939.1 | 895.3 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| array equal | 1,024 elements | 1,137.0 | 345.8 | 3.29× faster |
| random.rand | 3 elements | 480.3 | 146.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,103.5 | 942.6 | 3.29× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,457.2 | 746.3 | 3.29× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,512.9 | 31,436.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 102,579.9 | 31,095.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 880.5 | 266.7 | 3.30× faster |
| vecdot | 3 elements | 420.2 | 127.2 | 3.30× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,426.0 | 3,456.7 | 3.31× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,256.5 | 984.2 | 3.31× faster |
| ix | 3 elements | 1,634.4 | 492.7 | 3.32× faster |
| cumprod | 1,024 elements | 4,367.6 | 1,314.0 | 3.32× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,122.0 | 638.3 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| divmod | 3 elements | 562.3 | 168.5 | 3.34× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 162.5 | 3.34× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 566.5 | 169.5 | 3.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 625.0 | 186.7 | 3.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,207.0 | 957.0 | 3.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,161.7 | 645.0 | 3.35× faster |
| vstack | 3 elements | 1,354.2 | 404.0 | 3.35× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 616.8 | 184.0 | 3.35× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,504.2 | 448.2 | 3.36× faster |
| integer mod | 1,024 elements, int64 | 1,650.7 | 491.9 | 3.36× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,604.5 | 1,372.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.6 | 152.7 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,972.3 | 84,418.5 | 3.36× faster |
| broadcast arrays | 3 elements | 958.8 | 285.0 | 3.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,064.1 | 909.4 | 3.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,392.5 | 1,303.3 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 305.0 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,249.6 | 666.0 | 3.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 620.3 | 183.6 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 723.4 | 214.1 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 337.3 | 99.8 | 3.38× faster |
| Output reuse: add | 8 × 3, float64 | 360.7 | 106.5 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,766.2 | 36,212.7 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,046.1 | 898.4 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.2 | 159.8 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 538.3 | 158.6 | 3.39× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,215.6 | 945.7 | 3.40× faster |
| broadcast arrays | 1,024 elements | 1,026.2 | 301.7 | 3.40× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,328.5 | 35,662.5 | 3.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,350.0 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,257.7 | 369.5 | 3.40× faster |
| diff | 1,024 elements | 1,750.5 | 514.2 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 159.4 | 3.41× faster |
| Array method: sum | 1,024 elements | 524.2 | 153.4 | 3.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.0 | 310.0 | 3.42× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 825.0 | 241.2 | 3.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 603.9 | 176.6 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: take clip | 8 × 3, float64 | 746.0 | 218.0 | 3.42× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,227.5 | 650.7 | 3.42× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,309.3 | 966.8 | 3.42× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,117.5 | 618.5 | 3.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,670.3 | 487.5 | 3.43× faster |
| trace | 1 × 3 | 780.5 | 227.7 | 3.43× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,846.7 | 1,410.0 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,670.2 | 485.6 | 3.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,101.6 | 901.2 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,688.5 | 489.8 | 3.45× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,211.8 | 82,122.5 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,999.6 | 869.1 | 3.45× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,209.7 | 639.8 | 3.45× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 977.7 | 283.0 | 3.45× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 133,921,715.7 | 38,757,804.0 | 3.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,600.0 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.0 | 147.8 | 3.46× faster |
| 2D vector addition | indexed row, tuple as left operand | 532.3 | 153.9 | 3.46× faster |
| random.rand | 1,024 elements | 4,011.0 | 1,160.0 | 3.46× faster |
| flatnonzero | 3 elements | 768.5 | 222.3 | 3.46× faster |
| ravel multi index | 3 elements | 641.5 | 185.5 | 3.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,010.0 | 580.0 | 3.47× faster |
| rollaxis | 1 × 3 | 521.8 | 150.5 | 3.47× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.5 | 148.4 | 3.47× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 750.0 | 3.47× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,700.5 | 3,369.7 | 3.47× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,619.7 | 1,042.0 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.1 | 148.6 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.9 | 167.2 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,545.7 | 732.0 | 3.48× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.5 | 895.7 | 3.48× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,501.7 | 3,591.7 | 3.48× faster |
| diff | 3 elements | 1,445.0 | 414.7 | 3.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,324.7 | 2,102.3 | 3.48× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.0 | 4,900.0 | 3.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 164.4 | 3.49× faster |
| array equiv | 3 elements | 1,058.5 | 303.3 | 3.49× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,913.3 | 81,910.0 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 550.0 | 3.49× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 836.0 | 239.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,621.5 | 749.2 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 500.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,851.2 | 3,380.5 | 3.51× faster |
| argmax | 1,024 elements | 1,069.7 | 305.0 | 3.51× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 11,112.5 | 3,167.0 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,991.0 | 567.2 | 3.51× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.8 | 723.4 | 3.51× faster |
| ones like | 1,024 elements | 1,098.2 | 312.8 | 3.51× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,460.7 | 700.7 | 3.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,041.8 | 80,828.0 | 3.51× faster |
| integer operator.matmul | 3 elements, int64 | 462.9 | 131.7 | 3.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 156.3 | 3.51× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,412.9 | 685.9 | 3.52× faster |
| identity | 32 × 32 | 1,522.2 | 432.5 | 3.52× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,910.6 | 38,874.0 | 3.52× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,253.0 | 923.5 | 3.52× faster |
| Output reuse: logical not | 512 × 3, float64 | 918.3 | 260.5 | 3.52× faster |
| Array method: any | 1,024 elements | 911.5 | 258.5 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 550.0 | 3.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,476.9 | 700.8 | 3.53× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 721.1 | 203.9 | 3.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,124.9 | 600.0 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 519.9 | 146.7 | 3.54× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 630.0 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 607.0 | 171.1 | 3.55× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,665.0 | 1,314.5 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,653.9 | 747.7 | 3.55× faster |
| Output reuse: divide | 8 × 3, float64 | 352.5 | 99.3 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 528.7 | 148.8 | 3.55× faster |
| random.uniform | 1,024 elements | 4,998.0 | 1,406.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| mod | 1,024 elements | 4,908.7 | 1,380.3 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 527.9 | 148.3 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,955.0 | 1,670.0 | 3.57× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,564.5 | 718.7 | 3.57× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,252.3 | 911.2 | 3.57× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 839.3 | 235.0 | 3.57× faster |
| stack | 1,024 elements | 1,800.1 | 503.5 | 3.58× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,293.0 | 921.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 619.5 | 173.0 | 3.58× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 38,447,471.0 | 10,737,325.3 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.3 | 148.6 | 3.58× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 507.0 | 141.5 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 558.6 | 155.9 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.0 | 142.2 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,810.5 | 783.6 | 3.59× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 134,558.1 | 37,488.7 | 3.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,487.5 | 1,249.6 | 3.59× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.9 | 148.6 | 3.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 738.5 | 205.5 | 3.59× faster |
| Output reuse: sum | 512 × 3, float64 | 6,210.0 | 1,726.0 | 3.60× faster |
| Arguments: take wrap | 8 × 3, float64 | 757.5 | 210.5 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| rollaxis | 16 × 64 | 523.0 | 145.2 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 529.6 | 147.1 | 3.60× faster |
| take | 1,024 elements | 1,376.0 | 382.0 | 3.60× faster |
| integer true divide | 3 elements, int64 | 517.2 | 143.5 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.9 | 153.4 | 3.60× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 706.0 | 195.8 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,160.2 | 598.8 | 3.61× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,211.0 | 889.8 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 606.6 | 168.0 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 3,920.0 | 1,085.0 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,483.2 | 686.3 | 3.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,740.0 | 1,310.0 | 3.62× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,616.7 | 1,275.3 | 3.62× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,047.2 | 1,393.2 | 3.62× faster |
| squared distance | 1,024 elements | 1,306.5 | 360.6 | 3.62× faster |
| Output reuse: sign | 512 × 3, float64 | 1,537.2 | 424.0 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,100.8 | 578.9 | 3.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,450.8 | 83,326.5 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,841.4 | 782.8 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 542.3 | 149.4 | 3.63× faster |
| isclose | 128 × 128, strided float64, broadcast column | 48,327.7 | 13,294.2 | 3.64× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.0 | 115.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.5 | 142.2 | 3.64× faster |
| allclose | 128 × 128, strided float64, broadcast column | 49,252.7 | 13,525.5 | 3.64× faster |
| Output reuse: minimum | 8 × 3, float64 | 342.5 | 94.0 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 629.3 | 172.7 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 230.0 | 3.65× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 980.0 | 3.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 743.0 | 203.2 | 3.66× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 934.7 | 255.5 | 3.66× faster |
| Output reuse: multiply | 8 × 3, float64 | 359.5 | 98.3 | 3.66× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 830.0 | 3.66× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,033.0 | 282.0 | 3.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,705.8 | 81,536.0 | 3.66× faster |
| count nonzero | 16,384 values, packed bool | 819.2 | 223.5 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 599.9 | 3.67× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 124,499.4 | 33,944.2 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,682.4 | 457.8 | 3.67× faster |
| array equal | 3 elements | 873.3 | 237.5 | 3.68× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 123,450.9 | 33,520.5 | 3.68× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,521.5 | 413.0 | 3.68× faster |
| Output reuse: maximum | 8 × 3, float64 | 346.0 | 93.8 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 730.5 | 197.7 | 3.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 999.9 | 3.70× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,207.3 | 866.2 | 3.70× faster |
| squared length | 128 values, packed bool | 196.2 | 53.0 | 3.70× faster |
| Arguments: full like shape | 8 × 3, float64 | 844.5 | 228.0 | 3.70× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,189.5 | 591.0 | 3.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,203.5 | 594.5 | 3.71× faster |
| squared length | 16,384 values, packed bool | 817.5 | 220.5 | 3.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,481.2 | 668.8 | 3.71× faster |
| integer divide | 3 elements, int64 | 534.6 | 144.0 | 3.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,741.8 | 468.7 | 3.72× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,713.9 | 47,801.5 | 3.72× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,036.0 | 2,426.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| Output reuse: fabs | 8 × 3, float64 | 274.5 | 73.5 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,110.9 | 564.8 | 3.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,880.0 | 3.74× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,668.2 | 446.0 | 3.74× faster |
| Output reuse: subtract | 8 × 3, float64 | 370.5 | 99.0 | 3.74× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,060.0 | 1,350.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 647.3 | 172.7 | 3.75× faster |
| hstack | 1,024 elements | 1,359.8 | 361.9 | 3.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,310.2 | 614.8 | 3.76× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,261.5 | 867.5 | 3.76× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,532.7 | 32,582.0 | 3.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,707.0 | 453.9 | 3.76× faster |
| where | 1,024 elements | 1,077.5 | 286.5 | 3.76× faster |
| remainder | 1,024 elements | 5,213.0 | 1,385.7 | 3.76× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,480.7 | 659.3 | 3.76× faster |
| full like | 3 elements | 650.3 | 172.8 | 3.76× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,980.7 | 1,320.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| linalg.norm | 1,024 elements | 1,263.8 | 333.8 | 3.79× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 181,040.7 | 47,816.2 | 3.79× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,787.8 | 3,637.7 | 3.79× faster |
| Array method: sum | 3 elements | 359.9 | 94.9 | 3.79× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 122,803.2 | 32,379.0 | 3.79× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,173.2 | 836.0 | 3.80× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,305.0 | 5,875.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 712.1 | 187.5 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,706.2 | 1,237.1 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,027.7 | 532.8 | 3.81× faster |
| 2D vector addition | existing row, tuple as left operand | 424.3 | 111.4 | 3.81× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 484.7 | 127.3 | 3.81× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,355.5 | 1,143.0 | 3.81× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,223.5 | 6,861.5 | 3.82× faster |
| where | 3 elements | 525.5 | 137.2 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,145.7 | 559.8 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 897.7 | 234.0 | 3.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.6 | 117.4 | 3.84× faster |
| 3D vector addition | existing row, tuple as right operand | 448.2 | 116.6 | 3.84× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,364.7 | 875.0 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 430.8 | 111.9 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.8 | 110.5 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,359.4 | 868.8 | 3.87× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,568.7 | 5,828.7 | 3.87× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,996.0 | 515.5 | 3.87× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,976.5 | 1,026.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| radians | 1,024 elements | 1,190.3 | 307.0 | 3.88× faster |
| rad2deg | 1,024 elements | 1,191.6 | 307.4 | 3.88× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,949.5 | 502.3 | 3.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,150.4 | 553.1 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 24,539.5 | 6,310.2 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| integer operator.true divide | 3 elements, int64 | 533.2 | 137.1 | 3.89× faster |
| Output reuse: positive | 512 × 3, float64 | 802.7 | 206.3 | 3.89× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,681.7 | 1,202.5 | 3.89× faster |
| matmul | 1,024 elements | 886.4 | 227.6 | 3.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,160.9 | 554.7 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,474.6 | 33,438.5 | 3.90× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,244.5 | 830.0 | 3.91× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,925.9 | 33,227.2 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,445.3 | 876.6 | 3.93× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,335.0 | 847.5 | 3.94× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,064.8 | 3,570.6 | 3.94× faster |
| identity | 2 × 2 | 1,231.8 | 312.5 | 3.94× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,925.7 | 991.5 | 3.96× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,125.7 | 788.8 | 3.96× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,613.5 | 1,416.3 | 3.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,615.6 | 657.8 | 3.98× faster |
| count nonzero | 128 values, packed bool | 197.2 | 49.5 | 3.98× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,289.5 | 825.0 | 3.99× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 847.5 | 212.5 | 3.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,440.0 | 862.3 | 3.99× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,337.7 | 2,837.8 | 4.00× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,320.0 | 3,331.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,200.0 | 550.0 | 4.00× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,376.6 | 49,528.7 | 4.01× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,356.0 | 837.7 | 4.01× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,256.7 | 810.3 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 448.6 | 111.5 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,435.0 | 1,350.0 | 4.03× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,492.8 | 48,298.7 | 4.03× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 731.3 | 181.3 | 4.03× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,192.2 | 294.5 | 4.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 722.7 | 178.1 | 4.06× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,450.5 | 850.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| operator.matmul | 3 elements | 445.0 | 109.5 | 4.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,100.4 | 762.9 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 472.9 | 116.2 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 479.7 | 117.9 | 4.07× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,061.0 | 751.0 | 4.08× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,465.7 | 4,277.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 455.4 | 111.4 | 4.09× faster |
| deg2rad | 1,024 elements | 1,189.9 | 289.9 | 4.10× faster |
| squared length | 128 values, stepped bool | 231.0 | 56.3 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.8 | 182.8 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| Arguments: ones like shape | 8 × 3, float64 | 874.2 | 212.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| degrees | 1,024 elements | 1,256.3 | 304.5 | 4.13× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,944.2 | 955.2 | 4.13× faster |
| integer divide | 1,024 elements, int64 | 1,272.4 | 307.8 | 4.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 878.9 | 212.5 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 464.4 | 112.1 | 4.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,394.9 | 578.1 | 4.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 777.7 | 187.5 | 4.15× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,199.2 | 2,940.2 | 4.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,486.7 | 2,768.0 | 4.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,313.3 | 557.4 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 460.7 | 111.0 | 4.15× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,149.0 | 999.0 | 4.15× faster |
| full | 3 elements | 522.2 | 125.7 | 4.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 753.1 | 181.3 | 4.16× faster |
| meshgrid | two 32-element vectors | 7,875.7 | 1,893.0 | 4.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,334.0 | 560.9 | 4.16× faster |
| 2D vector subtraction | existing row, tuple as left operand | 464.4 | 111.6 | 4.16× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 1,050.0 | 4.16× faster |
| Array protocol: iter | 1,024 int64 elements | 21,617.0 | 5,192.4 | 4.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,496.5 | 359.0 | 4.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,977.0 | 954.0 | 4.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.8 | 106.8 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 467.6 | 111.9 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.7 | 111.2 | 4.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,220.0 | 530.0 | 4.19× faster |
| indices | 32 × 32 | 2,376.2 | 567.2 | 4.19× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,305.5 | 311.4 | 4.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 410.0 | 4.20× faster |
| interp.unordered | 3 elements | 611.8 | 145.8 | 4.20× faster |
| vecdot | 1,024 elements | 856.5 | 204.0 | 4.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 196.9 | 46.9 | 4.20× faster |
| broadcast shapes | 1,024 elements | 894.2 | 212.8 | 4.20× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,964.8 | 942.7 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 744.5 | 177.0 | 4.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,319.9 | 550.4 | 4.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,317.6 | 549.6 | 4.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,388.7 | 565.6 | 4.22× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 104,932.4 | 24,834.5 | 4.23× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,999.6 | 45,568.2 | 4.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,695.9 | 47,768.0 | 4.24× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,766.4 | 14,790.5 | 4.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 737.1 | 173.4 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 903.5 | 212.5 | 4.25× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,515.5 | 826.5 | 4.25× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,981.8 | 47,719.2 | 4.25× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,875.0 | 910.0 | 4.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 748.8 | 175.8 | 4.26× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,113.7 | 496.0 | 4.26× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,790.5 | 889.0 | 4.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,181.5 | 744.5 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 193.7 | 45.3 | 4.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 735.5 | 172.0 | 4.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,535.9 | 591.4 | 4.29× faster |
| Output reuse: less | 8 × 3, float64 | 345.3 | 80.5 | 4.29× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,325.2 | 775.3 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 738.3 | 171.9 | 4.30× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,164.2 | 736.5 | 4.30× faster |
| Output reuse: mean | 512 × 3, float64 | 7,420.2 | 1,726.7 | 4.30× faster |
| Output reuse: not equal | 8 × 3, float64 | 350.5 | 81.5 | 4.30× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,689.0 | 1,090.0 | 4.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,245.7 | 521.5 | 4.31× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 195.0 | 4.31× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,217.1 | 48,095.2 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 195.3 | 45.3 | 4.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,250.0 | 4.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,377.7 | 550.4 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 189.1 | 43.8 | 4.32× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 381.5 | 88.3 | 4.32× faster |
| clip | 1,024 elements | 1,661.5 | 383.6 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,473.6 | 44,852.2 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 745.3 | 171.9 | 4.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 351.2 | 81.0 | 4.34× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 769.1 | 177.3 | 4.34× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 650.0 | 4.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,112.1 | 716.4 | 4.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 252,235.1 | 58,057.0 | 4.34× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 383.8 | 88.3 | 4.35× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 200.0 | 4.35× faster |
| integer true divide | 1,024 elements, int64 | 1,335.3 | 306.9 | 4.35× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.2 | 182.0 | 4.35× faster |
| Output reuse: equal | 8 × 3, float64 | 348.0 | 79.8 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 171.9 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 490.0 | 4.37× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,531.7 | 808.5 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 349.0 | 79.8 | 4.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,494.9 | 47,160.7 | 4.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 470.0 | 4.38× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,483.5 | 1,477.5 | 4.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: index range | 8 × 3, float64 | 1,449.2 | 329.3 | 4.40× faster |
| around | 1,024 elements | 947.2 | 215.0 | 4.41× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,306.7 | 1,203.7 | 4.41× faster |
| stack | 3 elements | 1,301.7 | 295.1 | 4.41× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 400.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,598.0 | 1,041.7 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 200.0 | 45.3 | 4.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Output reuse: greater | 8 × 3, float64 | 353.5 | 80.0 | 4.42× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 190.0 | 4.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,489.7 | 787.5 | 4.43× faster |
| repeat | 1,024 elements | 2,093.5 | 471.7 | 4.44× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,946.7 | 438.2 | 4.44× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,523.3 | 1,018.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| ptp | 1,024 elements | 1,750.8 | 393.5 | 4.45× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,420.0 | 5,032.9 | 4.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,329.9 | 5,905.0 | 4.46× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 250,454.8 | 56,108.2 | 4.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,757.0 | 841.3 | 4.47× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 165.2 | 4.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,057.5 | 458.2 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,027.7 | 674.2 | 4.49× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,178.0 | 707.5 | 4.49× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 650.0 | 4.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,298.5 | 733.2 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 180.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,033.2 | 673.4 | 4.50× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 211,911.6 | 47,021.7 | 4.51× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 325.8 | 72.2 | 4.51× faster |
| 2D vector cross product | pre-existing rows | 331.2 | 73.3 | 4.52× faster |
| Output reuse: amax | 512 × 3, float64 | 8,746.2 | 1,933.0 | 4.52× faster |
| repeat | 3 elements | 646.7 | 142.5 | 4.54× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 630.0 | 4.54× faster |
| broadcast shapes | 3 elements | 1,021.2 | 224.7 | 4.54× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 220.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,013.3 | 2,636.7 | 4.56× faster |
| 3D vector dot product | pre-existing rows | 353.6 | 77.5 | 4.56× faster |
| 2D vector dot product | pre-existing rows | 347.8 | 76.2 | 4.56× faster |
| all | 1,024 elements | 1,346.2 | 294.9 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,410.7 | 309.0 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,991.7 | 871.5 | 4.58× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,728.7 | 813.2 | 4.59× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,332.0 | 726.5 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,395.0 | 6,190.0 | 4.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 787.1 | 171.1 | 4.60× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 191,833.9 | 41,693.0 | 4.60× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,087.0 | 669.5 | 4.61× faster |
| interp | 3 elements | 653.0 | 141.5 | 4.61× faster |
| array | 1,024 elements | 19,420.0 | 4,207.7 | 4.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 470.0 | 4.62× faster |
| Output reuse: round | 512 × 3, float64 | 924.3 | 200.0 | 4.62× faster |
| distance | 1,024 elements | 1,751.3 | 378.7 | 4.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.63× faster |
| operator.matmul | 1,024 elements | 871.5 | 188.2 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 365.0 | 4.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,390.2 | 515.6 | 4.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,171.5 | 683.6 | 4.64× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 203.1 | 43.7 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,672.6 | 2,512.1 | 4.65× faster |
| hypot | 1,024 elements | 4,636.7 | 997.5 | 4.65× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,260.7 | 5,646.5 | 4.65× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,027.8 | 436.0 | 4.65× faster |
| unique: return index | 512 elements | 8,604.9 | 1,850.0 | 4.65× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,400.2 | 731.0 | 4.65× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,516.2 | 755.5 | 4.65× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,185.2 | 684.2 | 4.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,910.0 | 6,210.0 | 4.66× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,332.5 | 714.5 | 4.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,200.0 | 4.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,385.1 | 41,780.2 | 4.68× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 215.0 | 4.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,350.0 | 500.0 | 4.70× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,327.5 | 706.0 | 4.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,308.7 | 701.8 | 4.71× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 195,032.1 | 41,346.5 | 4.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.4 | 773.0 | 4.72× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,960.0 | 1,050.0 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,323.0 | 279.7 | 4.73× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,342.2 | 494.9 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 855.1 | 180.5 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,524.6 | 2,643.4 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,300.0 | 4.74× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,462.0 | 730.3 | 4.74× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,576.2 | 5,605.2 | 4.74× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,244.9 | 6,160.0 | 4.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 423.3 | 89.0 | 4.76× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,135.5 | 869.5 | 4.76× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,950.0 | 2,300.0 | 4.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,401.6 | 504.3 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 759.4 | 159.4 | 4.76× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,723.7 | 2,878.2 | 4.77× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,115.5 | 651.5 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,268.7 | 474.2 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,402.0 | 293.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,760.5 | 785.8 | 4.79× faster |
| round | 1,024 elements | 868.6 | 181.4 | 4.79× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,771.1 | 40,668.2 | 4.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,365.2 | 702.5 | 4.79× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,686.2 | 768.5 | 4.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,113.3 | 648.4 | 4.80× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,094.2 | 643.5 | 4.81× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,138.0 | 34,109.0 | 4.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,006.6 | 831.6 | 4.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,880.0 | 390.0 | 4.82× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,740.5 | 9,679.2 | 4.83× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,496.3 | 5,274.8 | 4.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,657.4 | 549.6 | 4.84× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,558.6 | 38,370.7 | 4.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,612.3 | 333.2 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,421.9 | 293.4 | 4.85× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,693.2 | 349.0 | 4.85× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 55,425.5 | 11,422.2 | 4.85× faster |
| Output reuse: prod | 512 × 3, float64 | 4,533.2 | 934.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: radians | 512 × 3, float64 | 1,621.5 | 333.5 | 4.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,241.0 | 666.4 | 4.86× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,150.0 | 4.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 470.0 | 4.87× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,121.2 | 845.7 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,749.7 | 972.5 | 4.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.0 | 1,300.0 | 4.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 404.2 | 82.8 | 4.89× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,698.7 | 347.5 | 4.89× faster |
| 3D vector squared length | pre-existing rows | 381.5 | 78.0 | 4.89× faster |
| argwhere | 1,024 elements | 3,632.8 | 741.3 | 4.90× faster |
| Output reuse: argmax | 8 × 3, float64 | 732.8 | 149.5 | 4.90× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,721.2 | 350.7 | 4.91× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 220.0 | 4.91× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,699.5 | 345.3 | 4.92× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 390.0 | 4.92× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,776.0 | 6,857.0 | 4.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 403.5 | 81.8 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 799.9 | 4.94× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,350.2 | 678.2 | 4.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,920.7 | 793.0 | 4.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,701.5 | 344.0 | 4.95× faster |
| broadcast to | 3 elements | 1,620.5 | 327.3 | 4.95× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 232,445.6 | 46,931.2 | 4.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,087.6 | 37,300.5 | 4.96× faster |
| moveaxis | 16 × 64 | 2,047.0 | 412.5 | 4.96× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 114,455.7 | 23,063.5 | 4.96× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,403.7 | 685.5 | 4.97× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,078.4 | 37,460.0 | 4.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,260.9 | 656.2 | 4.97× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,748.6 | 37,380.0 | 4.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,246.5 | 1,055.1 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,703.2 | 744.5 | 4.97× faster |
| broadcast to | 1,024 elements | 1,636.5 | 329.0 | 4.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,856.2 | 774.2 | 4.98× faster |
| Output reuse: argmin | 8 × 3, float64 | 737.0 | 147.7 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,376.2 | 275.8 | 4.99× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 113,654.2 | 22,769.2 | 4.99× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 238,988.8 | 47,836.7 | 5.00× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 735.7 | 147.2 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,653.2 | 22,715.5 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,581.3 | 514.8 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,907.8 | 578.9 | 5.02× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,407.0 | 677.2 | 5.03× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,438.5 | 682.7 | 5.04× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 736.7 | 146.3 | 5.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 351.5 | 69.8 | 5.04× faster |
| inner | 3 elements | 479.3 | 95.0 | 5.04× faster |
| bincount | 1,024 elements | 1,271.0 | 251.0 | 5.06× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,775.8 | 45,733.5 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| moveaxis | 1 × 3 | 2,054.5 | 404.8 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 360.0 | 5.08× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,259.3 | 1,821.2 | 5.08× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,355.8 | 660.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 895.7 | 175.8 | 5.10× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,960.4 | 22,152.5 | 5.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,126.2 | 1,004.3 | 5.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 370.0 | 5.11× faster |
| dot | 3 elements | 392.9 | 76.9 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,526.2 | 298.4 | 5.11× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,178.7 | 621.0 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,470.2 | 873.0 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 896.9 | 175.0 | 5.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 370.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,482.0 | 482.4 | 5.14× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,127.5 | 607.5 | 5.15× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,162.4 | 22,363.2 | 5.15× faster |
| prod | 1,024 elements | 2,357.0 | 456.7 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,349.2 | 261.3 | 5.16× faster |
| 2D vector squared length | pre-existing rows | 382.1 | 74.0 | 5.16× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,029.2 | 22,068.5 | 5.17× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 331.3 | 64.1 | 5.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,674.7 | 323.2 | 5.18× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,684.5 | 517.7 | 5.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 410.0 | 5.20× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 332.8 | 64.1 | 5.20× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,179.0 | 611.5 | 5.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,616.0 | 503.1 | 5.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 427.2 | 82.0 | 5.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.2 | 175.8 | 5.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| dot | 1,024 elements | 817.1 | 156.3 | 5.23× faster |
| Array method: mean | 1,024 elements | 1,623.5 | 310.5 | 5.23× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 115,341.7 | 22,056.2 | 5.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 237,026.6 | 45,308.2 | 5.23× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,904.5 | 363.8 | 5.24× faster |
| Output reuse: right shift | 8 × 3, int64 | 426.8 | 81.5 | 5.24× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,205.0 | 800.0 | 5.26× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,468.0 | 469.0 | 5.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,461.3 | 466.4 | 5.28× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,021.0 | 1,329.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| interp | 1,024 elements | 3,585.7 | 678.0 | 5.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,637.1 | 498.0 | 5.29× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,302.7 | 1,378.5 | 5.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,666.7 | 314.2 | 5.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,194.1 | 601.6 | 5.31× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,874.7 | 353.0 | 5.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.8 | 560.2 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,408.2 | 264.8 | 5.32× faster |
| determinant | 32 × 32 | 6,749.3 | 1,269.0 | 5.32× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,320.5 | 624.2 | 5.32× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,895.8 | 356.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| linalg.det | 32 × 32 | 6,420.0 | 1,201.4 | 5.34× faster |
| inner | 1,024 elements | 924.8 | 173.0 | 5.35× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 460.0 | 5.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,382.0 | 1,004.3 | 5.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,739.5 | 884.0 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.6 | 714.1 | 5.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,532.5 | 656.0 | 5.38× faster |
| nonzero | 1,024 elements | 2,352.8 | 434.5 | 5.41× faster |
| array split | 1,024 elements | 4,681.2 | 864.5 | 5.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,805.0 | 700.0 | 5.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,601.9 | 294.5 | 5.44× faster |
| squared length | 1,024 elements | 845.4 | 154.7 | 5.46× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,105.2 | 1,664.8 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,899.2 | 712.1 | 5.48× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 420.0 | 5.48× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,821.0 | 513.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,307.0 | 600.8 | 5.50× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,172.1 | 37,985.0 | 5.51× faster |
| zeros like | 1,024 elements | 905.3 | 163.7 | 5.53× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 978.1 | 176.6 | 5.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,932.6 | 33,947.7 | 5.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,230.0 | 580.0 | 5.57× faster |
| split | 1,024 elements | 4,968.0 | 892.0 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 420.0 | 5.57× faster |
| hstack | 3 elements | 942.3 | 168.8 | 5.58× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,392.9 | 34,086.5 | 5.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,259.0 | 583.0 | 5.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,120.2 | 556.3 | 5.61× faster |
| diagflat | 32 elements | 2,784.2 | 496.0 | 5.61× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 239,463.3 | 42,606.0 | 5.62× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,998.7 | 1,778.7 | 5.62× faster |
| Arguments: unique options | 512 elements | 16,865.0 | 3,000.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,180.0 | 565.0 | 5.63× faster |
| array split | 3 elements | 4,098.2 | 727.2 | 5.64× faster |
| squared length | 3 elements | 423.4 | 75.0 | 5.65× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,207.5 | 568.0 | 5.65× faster |
| flatnonzero | 1,024 elements | 2,767.2 | 489.5 | 5.65× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 238,499.1 | 42,132.0 | 5.66× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,607.7 | 283.5 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,060.5 | 1,595.7 | 5.68× faster |
| meshgrid | two 3-element vectors | 7,386.7 | 1,296.2 | 5.70× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,107.7 | 720.2 | 5.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,374.2 | 240.6 | 5.71× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,121.6 | 32,926.2 | 5.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,169.7 | 554.8 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| ravel multi index | 1,024 elements | 3,780.2 | 660.3 | 5.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,586.0 | 623.5 | 5.75× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,898.1 | 33,171.2 | 5.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,173.5 | 551.2 | 5.76× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,269.0 | 912.7 | 5.77× faster |
| isneginf | 1,024 elements | 1,202.5 | 207.7 | 5.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 222,952.6 | 38,489.2 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,201.0 | 207.2 | 5.80× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,059.0 | 1,217.5 | 5.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 921.5 | 158.6 | 5.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,225.7 | 555.0 | 5.81× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,218.0 | 552.7 | 5.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,230.5 | 554.3 | 5.83× faster |
| Array method: mean | 3 elements | 1,436.5 | 246.0 | 5.84× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,185.0 | 6,366.0 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 360.9 | 61.7 | 5.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 210,755.1 | 35,966.2 | 5.86× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 357.8 | 60.9 | 5.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,990.0 | 1,190.0 | 5.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,689.9 | 2,840.0 | 5.88× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,234.8 | 210.0 | 5.88× faster |
| amin | 1,024 elements | 1,053.9 | 179.1 | 5.88× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,641.1 | 36,447.7 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| split | 3 elements | 4,454.7 | 755.5 | 5.90× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 222,981.1 | 37,794.5 | 5.90× faster |
| expand dims | 1,024 elements | 1,257.5 | 213.0 | 5.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,746.7 | 295.8 | 5.91× faster |
| ones | 3 elements | 537.2 | 90.4 | 5.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,287.2 | 551.5 | 5.96× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 364.1 | 60.9 | 5.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,455.9 | 407.8 | 6.02× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,251.9 | 539.4 | 6.03× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 360.9 | 59.4 | 6.08× faster |
| around | 3 elements | 740.5 | 121.8 | 6.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,335.0 | 1,205.0 | 6.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,649.2 | 926.9 | 6.09× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,395.0 | 885.0 | 6.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 440.0 | 6.11× faster |
| isclose | 1,024 elements | 10,757.0 | 1,758.2 | 6.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,245.0 | 2,490.0 | 6.12× faster |
| random.uniform | 3 elements | 1,197.5 | 195.5 | 6.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,705.0 | 2,400.0 | 6.13× faster |
| Output reuse: stack | 512 × 3, float64 | 5,238.2 | 849.8 | 6.16× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,174.7 | 190.5 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,677.2 | 4,796.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,079.2 | 4,029.0 | 6.22× faster |
| outer | 3 elements | 1,126.0 | 180.5 | 6.24× faster |
| argmin | 1,024 elements | 1,139.5 | 182.3 | 6.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,605.0 | 2,480.0 | 6.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| amax | 1,024 elements | 1,121.0 | 177.0 | 6.33× faster |
| linspace | 1,024 elements | 3,194.8 | 502.9 | 6.35× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,200.0 | 2,545.0 | 6.37× faster |
| Output reuse: amin | 512 × 3, float64 | 8,497.0 | 1,334.8 | 6.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| Arguments: var correction | 512 × 3, float64 | 14,760.0 | 2,310.0 | 6.39× faster |
| expand dims | 3 elements | 1,253.0 | 195.3 | 6.42× faster |
| Arguments: std correction | 512 × 3, float64 | 15,245.0 | 2,375.0 | 6.42× faster |
| take | 3 elements | 726.3 | 113.0 | 6.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,137.1 | 27,831.5 | 6.44× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,669.0 | 7,975.5 | 6.48× faster |
| argmax | 3 elements | 779.2 | 120.0 | 6.49× faster |
| searchsorted | 3 elements | 685.7 | 105.5 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: take | 512 × 3, float64 | 2,354.7 | 362.0 | 6.50× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,580.0 | 2,390.0 | 6.52× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 500.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 435.0 | 6.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,210.5 | 488.3 | 6.58× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,440.2 | 1,880.7 | 6.61× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,666.0 | 251.8 | 6.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,259.3 | 33,858.0 | 6.62× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,592.8 | 32,960.7 | 6.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,038.2 | 27,249.7 | 6.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,624.4 | 27,311.5 | 6.65× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,965.0 | 1,190.0 | 6.69× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,275.0 | 190.0 | 6.71× faster |
| ones like | 3 elements | 823.0 | 122.5 | 6.72× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 430.0 | 6.74× faster |
| diagflat | 3 elements | 2,511.7 | 372.2 | 6.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 600.0 | 6.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,078.9 | 159.4 | 6.77× faster |
| argsort | 3 elements, non-monotonic | 977.2 | 144.2 | 6.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,048.4 | 29,580.5 | 6.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,219.0 | 471.5 | 6.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,877.9 | 29,385.0 | 6.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,355.9 | 490.6 | 6.84× faster |
| unique: return index | 8 elements | 2,805.0 | 410.0 | 6.84× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,779.7 | 260.0 | 6.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,658.0 | 242.0 | 6.85× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 420.0 | 6.88× faster |
| Output reuse: var | 512 × 3, float64 | 16,744.0 | 2,419.7 | 6.92× faster |
| round | 3 elements | 666.7 | 96.3 | 6.92× faster |
| linspace: dtype=bool | 8 samples | 3,060.0 | 440.0 | 6.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.0 | 390.0 | 6.96× faster |
| tile | 1,024 elements | 2,288.0 | 327.7 | 6.98× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,808.4 | 26,181.0 | 6.98× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,206.5 | 887.0 | 7.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 997.5 | 142.5 | 7.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 525.0 | 74.7 | 7.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 390.0 | 7.03× faster |
| cumsum | 3 elements | 1,033.5 | 147.0 | 7.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,750.0 | 1,100.0 | 7.05× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,451.5 | 1,195.7 | 7.07× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,725.2 | 244.0 | 7.07× faster |
| argmin | 3 elements | 795.5 | 112.0 | 7.10× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 206,784.3 | 29,095.0 | 7.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,695.3 | 1,359.8 | 7.13× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,247.4 | 1,857.4 | 7.13× faster |
| Output reuse: std | 512 × 3, float64 | 17,768.2 | 2,491.0 | 7.13× faster |
| linspace: retstep=True | 8 samples | 2,645.0 | 370.0 | 7.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 1,100.0 | 7.18× faster |
| isneginf | 3 elements | 842.5 | 116.8 | 7.22× faster |
| Array method: all | 3 elements | 641.2 | 88.8 | 7.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,280.5 | 315.6 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 340.0 | 7.24× faster |
| allclose | 1,024 elements | 11,952.7 | 1,646.0 | 7.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,650.0 | 7.27× faster |
| sum | 1,024 elements | 1,139.8 | 156.3 | 7.29× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,037.1 | 27,774.0 | 7.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,617.8 | 27,685.2 | 7.39× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,763.2 | 238.0 | 7.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.2 | 165.2 | 7.44× faster |
| indices | 2 × 2 | 1,728.5 | 230.5 | 7.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,684.9 | 3,405.0 | 7.54× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 495.3 | 65.6 | 7.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,251.6 | 429.7 | 7.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,545.6 | 26,495.5 | 7.57× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 566.0 | 74.7 | 7.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 485.2 | 64.1 | 7.57× faster |
| isposinf | 1,024 elements | 1,568.5 | 207.0 | 7.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,320.3 | 174.2 | 7.58× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,695.0 | 3,390.0 | 7.58× faster |
| zeros like | 3 elements | 676.5 | 89.1 | 7.60× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,949.2 | 256.5 | 7.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 489.1 | 64.1 | 7.63× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 493.0 | 64.1 | 7.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| Arguments: interp period | 8 elements | 6,021.5 | 781.0 | 7.71× faster |
| isposinf | 3 elements | 1,248.7 | 160.5 | 7.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,404.3 | 180.5 | 7.78× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 878.2 | 112.7 | 7.79× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 508,482.5 | 65,174.0 | 7.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,450.0 | 3,370.0 | 7.85× faster |
| Output reuse: sum | 8 × 3, float64 | 1,311.5 | 166.7 | 7.87× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,490.0 | 3,360.0 | 7.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,059.9 | 3,430.0 | 7.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 1,500.0 | 7.90× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 493.8 | 62.5 | 7.90× faster |
| 3D vector squared distance | pre-existing rows | 610.9 | 77.0 | 7.94× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,194.9 | 3,420.0 | 7.95× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 487.5 | 60.9 | 8.00× faster |
| Output reuse: amax | 8 × 3, float64 | 1,289.5 | 160.5 | 8.03× faster |
| cumprod | 3 elements | 960.6 | 119.0 | 8.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,593.8 | 196.9 | 8.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,520.0 | 3,390.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,599.6 | 196.5 | 8.14× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 422.0 | 51.8 | 8.15× faster |
| any | 3 elements | 1,305.7 | 159.5 | 8.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,790.0 | 3,380.0 | 8.22× faster |
| Output reuse: logical xor | 8 × 3, float64 | 858.5 | 104.2 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 850.0 | 8.24× faster |
| 2D vector squared distance | pre-existing rows | 603.1 | 73.1 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 838.7 | 101.5 | 8.26× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,460.8 | 176.8 | 8.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,330.0 | 1,610.0 | 8.28× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 434.5 | 52.2 | 8.32× faster |
| squared distance | 3 elements | 629.0 | 75.5 | 8.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,510.0 | 420.0 | 8.36× faster |
| interp.unordered | 1,024 elements | 44,739.7 | 5,352.7 | 8.36× faster |
| interp.periodic | 3 elements | 5,590.2 | 667.3 | 8.38× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,672.1 | 24,828.2 | 8.40× faster |
| ptp | 3 elements | 1,486.5 | 176.8 | 8.41× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,603.3 | 24,566.5 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,617.2 | 12,385.8 | 8.53× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,478.5 | 171.5 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,900.0 | 800.0 | 8.62× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 107,469.0 | 12,267.7 | 8.76× faster |
| prod | 3 elements | 1,019.7 | 115.5 | 8.83× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,544.7 | 11,905.0 | 8.87× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,277.5 | 144.0 | 8.87× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,315.0 | 148.0 | 8.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 853.2 | 96.0 | 8.89× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 207,265.8 | 23,303.7 | 8.89× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,726.3 | 23,115.5 | 8.90× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 108,741.7 | 12,206.7 | 8.91× faster |
| mean | 1,024 elements | 1,977.0 | 221.8 | 8.92× faster |
| Output reuse: amin | 8 × 3, float64 | 1,288.5 | 144.5 | 8.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,296.6 | 22,871.5 | 8.93× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,274.0 | 142.5 | 8.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 209,538.6 | 23,413.0 | 8.95× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,306.8 | 146.0 | 8.95× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,650.3 | 22,614.0 | 8.96× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,698.2 | 11,780.5 | 8.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,870.0 | 1,210.0 | 8.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,120.0 | 9.00× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,512.3 | 21,775.2 | 9.02× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,824.3 | 22,424.5 | 9.04× faster |
| var | 1,024 elements | 5,650.2 | 624.5 | 9.05× faster |
| 2D vector length (norm) | pre-existing rows | 781.0 | 85.9 | 9.09× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 109,831.2 | 12,077.0 | 9.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 43,344.5 | 4,748.2 | 9.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,720.7 | 188.5 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 270.0 | 9.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,255.6 | 22,179.0 | 9.16× faster |
| roll | 1,024 elements | 4,802.0 | 523.8 | 9.17× faster |
| clip | 3 elements | 1,309.5 | 142.7 | 9.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,294.5 | 141.0 | 9.18× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,513.1 | 21,580.2 | 9.20× faster |
| Output reuse: round | 8 × 3, float64 | 667.0 | 72.5 | 9.20× faster |
| linalg.norm | 3 elements | 752.8 | 81.6 | 9.23× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,523.8 | 165.0 | 9.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| squared length | 16,384 values, stepped bool | 5,113.2 | 553.0 | 9.25× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,182.5 | 127.8 | 9.26× faster |
| std | 1,024 elements | 6,056.7 | 653.5 | 9.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,349.1 | 21,937.2 | 9.27× faster |
| Output reuse: prod | 8 × 3, float64 | 1,418.3 | 153.0 | 9.27× faster |
| Output reuse: all | 8 × 3, float64 | 1,294.7 | 139.3 | 9.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.0 | 800.0 | 9.31× faster |
| cross | 1,024 × 3 | 16,616.0 | 1,780.2 | 9.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 650.0 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 769.1 | 81.9 | 9.39× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,799.5 | 191.5 | 9.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| sum | 3 elements | 944.7 | 98.5 | 9.59× faster |
| 2D vector distance | pre-existing rows | 1,016.5 | 105.9 | 9.60× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,149.5 | 119.8 | 9.60× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,081.5 | 112.5 | 9.61× faster |
| any | 1,024 elements | 1,554.3 | 161.3 | 9.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,632.5 | 168.8 | 9.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 180.0 | 9.72× faster |
| distance | 3 elements | 1,049.5 | 105.0 | 9.99× faster |
| 3D vector distance | pre-existing rows | 1,060.3 | 105.9 | 10.01× faster |
| amax | 3 elements | 983.9 | 98.2 | 10.02× faster |
| amin | 3 elements | 910.9 | 90.6 | 10.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,053.0 | 104.5 | 10.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,157.8 | 212.5 | 10.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,182.0 | 212.5 | 10.27× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,193.2 | 600.0 | 10.32× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,877.2 | 1,995.5 | 10.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,430.0 | 805.0 | 10.47× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,494.5 | 237.5 | 10.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,735.0 | 164.0 | 10.58× faster |
| random.randint | 3 elements | 2,903.0 | 273.0 | 10.63× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,369.2 | 128.2 | 10.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,785.0 | 1,180.0 | 10.83× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,756.5 | 162.0 | 10.84× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,051.6 | 17,983.5 | 10.85× faster |
| determinant | 3 × 3 | 1,539.8 | 140.9 | 10.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 777.0 | 71.0 | 10.94× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 185,501.6 | 16,676.5 | 11.12× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 186,105.3 | 16,655.2 | 11.17× faster |
| Output reuse: any | 512 × 3, float64 | 5,158.5 | 460.5 | 11.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,902.2 | 1,681.2 | 11.24× faster |
| fabs | 1,024 elements | 2,162.5 | 191.0 | 11.32× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,703.8 | 150.0 | 11.36× faster |
| mean | 3 elements | 1,740.5 | 152.5 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| all | 3 elements | 1,135.9 | 98.9 | 11.49× faster |
| linalg.det | 3 × 3 | 1,521.1 | 132.1 | 11.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,207.3 | 104.7 | 11.53× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,962.8 | 17,253.2 | 11.53× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,225.0 | 1,060.0 | 11.53× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,392.0 | 117.3 | 11.87× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,105.6 | 177.3 | 11.87× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 96,243.2 | 7,767.2 | 12.39× faster |
| nansum | 1,024 elements, finite/NaN | 4,729.5 | 379.0 | 12.48× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,132.5 | 169.0 | 12.62× faster |
| Output reuse: all | 512 × 3, float64 | 5,266.2 | 416.0 | 12.66× faster |
| linspace | 3 elements | 2,479.6 | 195.2 | 12.71× faster |
| argwhere | 3 elements | 1,600.0 | 124.7 | 12.83× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,896.7 | 147.0 | 12.90× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 116,283.9 | 8,939.2 | 13.01× faster |
| unique: return counts | 8 elements | 5,100.0 | 390.0 | 13.08× faster |
| 3D vector normalization | pre-existing rows | 1,220.4 | 93.2 | 13.09× faster |
| normalize | 3 elements | 1,221.9 | 93.3 | 13.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,349.7 | 102.5 | 13.17× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,149.9 | 2,120.0 | 13.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,111.3 | 159.0 | 13.28× faster |
| Output reuse: mean | 8 × 3, float64 | 2,325.5 | 172.5 | 13.48× faster |
| 2D vector normalization | pre-existing rows | 1,203.7 | 88.5 | 13.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 972.7 | 70.5 | 13.80× faster |
| tile | 3 elements | 1,988.7 | 144.0 | 13.81× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,795.0 | 2,080.0 | 13.84× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,342.3 | 13,959.2 | 13.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,246.1 | 160.9 | 13.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,480.9 | 176.6 | 14.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,367.2 | 168.0 | 14.09× faster |
| roll | 3 elements | 4,483.5 | 316.3 | 14.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,150.1 | 13,725.0 | 14.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,393.1 | 13,665.7 | 14.37× faster |
| random.seed | seed value | 1,399.3 | 97.0 | 14.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,935.0 | 550.0 | 14.43× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,610.0 | 2,120.0 | 14.44× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,457.1 | 13,447.0 | 14.46× faster |
| sum | 128 values, packed bool | 1,347.0 | 93.0 | 14.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,695.0 | 600.0 | 14.49× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,186.5 | 3,828.5 | 14.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 193,335.3 | 13,131.7 | 14.72× faster |
| Output reuse: var | 8 × 3, float64 | 5,143.7 | 347.3 | 14.81× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,024.6 | 13,117.0 | 14.87× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,970.8 | 13,064.0 | 15.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,960.1 | 12,928.5 | 15.00× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,782.7 | 513.7 | 15.15× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,335.8 | 12,366.2 | 15.15× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,344.0 | 349.3 | 15.30× faster |
| nanmin | 3 elements, finite/NaN | 1,686.7 | 110.0 | 15.33× faster |
| nanmax | 3 elements, finite/NaN | 1,715.7 | 111.5 | 15.39× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,590.0 | 2,110.0 | 15.45× faster |
| Output reuse: std | 8 × 3, float64 | 5,440.5 | 351.5 | 15.48× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,539.6 | 11,988.2 | 15.64× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,507.3 | 11,740.2 | 15.72× faster |
| Arguments: unique equal nan | 8 elements | 5,069.0 | 320.7 | 15.80× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,767.3 | 111.2 | 15.89× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,919.8 | 11,520.2 | 15.96× faster |
| Array protocol: contains | 3 int64 elements | 1,036.2 | 64.7 | 16.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,689.3 | 11,676.2 | 16.07× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,621.4 | 11,365.0 | 16.16× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,749.1 | 11,365.7 | 16.17× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,159.6 | 11,501.0 | 16.19× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,359.2 | 207.0 | 16.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,158.9 | 11,312.0 | 16.28× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 185,953.6 | 11,274.5 | 16.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,590.0 | 1,665.0 | 16.57× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,689.9 | 1,670.0 | 16.58× faster |
| Arguments: unique options | 8 elements | 8,729.2 | 522.5 | 16.71× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,656.0 | 335.0 | 16.88× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,893.0 | 169.0 | 17.12× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,975.0 | 1,630.0 | 17.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,545.0 | 1,720.0 | 17.18× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 221,727.4 | 12,629.5 | 17.56× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,791.2 | 158.3 | 17.64× faster |
| Arguments: var correction | 8 × 3, float64 | 5,391.0 | 300.5 | 17.94× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,229.7 | 286.5 | 18.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,864.9 | 1,410.0 | 18.34× faster |
| unique | 1,024 elements | 8,256.6 | 448.1 | 18.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,890.0 | 1,405.0 | 18.43× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,540.0 | 1,360.0 | 19.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,690.0 | 1,360.0 | 19.62× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,703.7 | 186.0 | 19.91× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,186.2 | 837.0 | 20.53× faster |
| nansum | 3 elements, finite/NaN | 2,514.0 | 121.5 | 20.69× faster |
| Arguments: std correction | 8 × 3, float64 | 5,837.5 | 280.8 | 20.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,820.5 | 278.8 | 20.88× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,500.0 | 596.5 | 20.96× faster |
| unique: return counts | 512 elements | 7,290.0 | 345.0 | 21.13× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,161.2 | 179.2 | 23.21× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,265.2 | 474.5 | 23.74× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,403.7 | 455.0 | 25.06× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,687.2 | 893.5 | 25.39× faster |
| unique | 3 elements | 4,900.0 | 188.1 | 26.05× faster |
| sum | 16,384 values, packed bool | 7,973.7 | 260.0 | 30.67× faster |
| unique: axis=0, return counts | 512 × 2 | 133,924.8 | 4,290.0 | 31.22× faster |
| unique: axis=0, return index | 8 × 2 | 16,095.0 | 510.0 | 31.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,064.9 | 5,955.0 | 31.58× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,755.0 | 685.0 | 31.76× faster |
| std | 3 elements | 5,159.5 | 161.5 | 31.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,799.8 | 4,470.0 | 32.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,660.5 | 579.7 | 33.91× faster |
| isclose | 3 elements | 8,644.0 | 251.5 | 34.37× faster |
| unique: axis=0, return counts | 8 × 2 | 18,120.0 | 520.0 | 34.85× faster |
| unique: axis=0, return index | 512 × 2 | 138,924.8 | 3,870.0 | 35.90× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 72,586.2 | 1,849.0 | 39.26× faster |
| var | 3 elements | 4,881.5 | 119.5 | 40.85× faster |
| allclose | 3 elements | 9,579.5 | 153.5 | 62.41× faster |
| 3D vector cross product | pre-existing rows | 11,045.0 | 92.2 | 119.84× faster |
| cross | 3 elements | 11,618.0 | 92.5 | 125.59× faster |
| Array protocol: repr | 3 int64 elements | 13,761.0 | 106.2 | 129.54× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,485.0 | 158.0 | 135.98× faster |
| coplanar | 4 points | 13,663.7 | 55.5 | 246.19× faster |
| coplanar | 1,024 points | 741,697.3 | 1,026.2 | 722.73× faster |
| get vector math | Python setting | — | 55.0 | — |
| set vector math | Python setting | — | 56.6 | — |
| vector math | Python setting | — | 972.9 | — |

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
